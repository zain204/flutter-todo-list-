import 'package:flutter/material.dart';

class listt extends StatefulWidget {
  const listt({super.key});

  @override
  State<listt> createState() => _listtState();
}

class _listtState extends State<listt> {
  var list = [];
  var addcontroller = TextEditingController();
  var updatecontroller = TextEditingController();
add(){
  setState(() {
     list.add(addcontroller.text);
  });
  
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
            label: Text("Add data here"),
            border:OutlineInputBorder(
              borderRadius: BorderRadius.circular(50)
            ) 
          ),
           controller: addcontroller,
           
        ),
        actions: [
          ElevatedButton(onPressed: (){
          add();
          addcontroller.clear();
          }, child:Text("add") )
        ],
      ),
      body: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (context,index){
          return Container(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: ListTile(
                tileColor: Colors.grey,
                
                leading: Text("$index"),
                title: Text("${list[index]}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(onPressed: (){
                      showDialog(context: context, 
                      builder: (context){
                        return AlertDialog(
                          title: Text("update data"),
                           content: TextField(
                            controller: updatecontroller,
                             decoration: InputDecoration(
                              label: Text("update data here"),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30)
                              )
                                ),
                            
                           ),
                           actions: [
                            ElevatedButton(onPressed: (){
                               setState(() {
                                 list[index] = updatecontroller.text;
                               updatecontroller.clear();
                               });
                               Navigator.pop(context);
                            }, child: Text("update data"))
                           ],
                        );
                      });
                    }, icon: Icon(Icons.edit)),
                    IconButton(onPressed: (){
                      setState(() {
                        list.removeAt(index);
                      });
                      
                    }, icon: Icon(Icons.delete))
                  ],
                ),
              ),
            ),
          );
        }),
    );
  }
}