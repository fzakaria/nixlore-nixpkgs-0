From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] jetbrains.plugins: update
Date: Mon, 16 Feb 2026 12:13:01 +0000
Message-ID: <491013.patch.a00c79c1bbba@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/a00c79c1bbbafd43607ab1ee97e9541912905538
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: plugins have been dropped on master
---
 .../editors/jetbrains/plugins/plugins.json    | 642 +++++++++---------
 1 file changed, 323 insertions(+), 319 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 41362545e293..03752099a202 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -17,17 +17,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip"
+        "253.28294.337": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip"
       },
       "name": "ideavim"
     },
@@ -42,7 +42,7 @@
       ],
       "builds": {
         "252.28238.7": "https://plugins.jetbrains.com/files/1347/918482/scala-intellij-bin-2025.2.51.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/1347/918481/scala-intellij-bin-2025.3.26.zip"
+        "253.29346.138": "https://plugins.jetbrains.com/files/1347/943891/scala-intellij-bin-2025.3.28.zip"
       },
       "name": "scala"
     },
@@ -69,11 +69,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip"
       },
       "name": "stringmanipulation"
     },
@@ -100,11 +100,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip"
       },
       "name": "handlebars-mustache"
     },
@@ -131,11 +131,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/6954/939222/Kotlin-253.30387.90-IJ.zip"
       },
       "name": "kotlin"
     },
@@ -162,11 +162,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip"
       },
       "name": "ini"
     },
@@ -193,11 +193,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip"
       },
       "name": "acejump"
     },
@@ -224,11 +224,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip"
       },
       "name": "grep-console"
     },
@@ -255,11 +255,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip"
       },
       "name": "file-watchers"
     },
@@ -296,11 +296,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7212/932646/cucumber-java-253.30387.20.zip"
       },
       "name": "cucumber-for-java"
     },
@@ -309,7 +309,7 @@
         "phpstorm"
       ],
       "builds": {
-        "253.29346.151": "https://plugins.jetbrains.com/files/7219/911329/Symfony_Plugin-2025.1.282.zip"
+        "253.29346.151": "https://plugins.jetbrains.com/files/7219/941667/Symfony_Plugin-2026.1.286.zip"
       },
       "name": "symfony-plugin"
     },
@@ -337,13 +337,13 @@
         "252.28238.29": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
         "253.28294.337": "https://plugins.jetbrains.com/files/7322/908768/python-ce-253.28294.334.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip"
+        "253.29346.138": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7322/939236/python-ce-253.30387.90.zip"
       },
       "name": "python-community-edition"
     },
@@ -364,17 +364,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip"
+        "253.28294.337": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip"
       },
       "name": "asciidoc"
     },
@@ -401,11 +401,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
         "253.29346.140": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
         "253.29346.141": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
         "253.29346.143": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
         "253.29346.144": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
         "253.29346.151": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar"
+        "253.29346.170": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar"
       },
       "name": "wakatime"
     },
@@ -426,17 +426,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip"
+        "253.28294.337": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip"
       },
       "name": "gittoolbox"
     },
@@ -463,11 +463,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/7724/934041/clouds-docker-impl-253.30387.30.zip"
       },
       "name": "docker"
     },
@@ -494,11 +494,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip"
       },
       "name": "graphql"
     },
@@ -523,11 +523,11 @@
         "253.29346.138": null,
         "253.29346.140": null,
         "253.29346.141": null,
-        "253.29346.142": null,
         "253.29346.143": null,
         "253.29346.144": null,
         "253.29346.151": null,
-        "253.29346.170": null
+        "253.29346.170": null,
+        "253.30387.127": null
       },
       "name": "-deprecated-rust"
     },
@@ -552,11 +552,11 @@
         "253.29346.138": null,
         "253.29346.140": null,
         "253.29346.141": null,
-        "253.29346.142": null,
         "253.29346.143": null,
         "253.29346.144": null,
         "253.29346.151": null,
-        "253.29346.170": null
+        "253.29346.170": null,
+        "253.30387.127": null
       },
       "name": "-deprecated-rust-beta"
     },
@@ -583,11 +583,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/8195/908791/toml-253.28294.334.zip"
       },
       "name": "toml"
     },
@@ -624,11 +624,11 @@
         "253.29346.139": null,
         "253.29346.140": null,
         "253.29346.141": null,
-        "253.29346.142": null,
         "253.29346.143": null,
         "253.29346.144": null,
         "253.29346.151": null,
-        "253.29346.170": null
+        "253.29346.170": null,
+        "253.30387.127": null
       },
       "name": "ide-features-trainer"
     },
@@ -655,11 +655,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip"
       },
       "name": "nixidea"
     },
@@ -686,11 +686,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip"
       },
       "name": "gherkin"
     },
@@ -709,19 +709,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/9525/909501/dotenv-253.28294.351.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/9525/909501/dotenv-253.28294.351.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip"
+        "252.28238.29": null,
+        "252.28238.7": null,
+        "253.28294.337": null,
+        "253.28294.432": null,
+        "253.29346.138": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/9525/952937/dotenv-253.30387.193.zip"
       },
       "name": "-env-files"
     },
@@ -757,11 +757,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
         "253.29346.140": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
         "253.29346.141": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.142": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
         "253.29346.143": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
         "253.29346.144": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
         "253.29346.151": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar"
+        "253.29346.170": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "253.30387.127": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar"
       },
       "name": "ansi-highlighter-premium"
     },
@@ -788,11 +788,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip"
       },
       "name": "key-promoter-x"
     },
@@ -819,11 +819,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip"
       },
       "name": "randomness"
     },
@@ -842,19 +842,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip"
       },
       "name": "csv-editor"
     },
@@ -881,11 +881,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip"
       },
       "name": "rainbow-brackets"
     },
@@ -912,11 +912,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip"
       },
       "name": "dot-language"
     },
@@ -937,17 +937,17 @@
       "builds": {
         "252.28238.29": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
         "252.28238.7": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip"
+        "253.28294.337": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip"
       },
       "name": "hocon"
     },
@@ -972,11 +972,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip"
       },
       "name": "go-template"
     },
@@ -995,19 +995,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip"
       },
       "name": "extra-icons"
     },
@@ -1026,19 +1026,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/11349/909846/aws-toolkit-jetbrains-standalone-3.100.252.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/11349/909846/aws-toolkit-jetbrains-standalone-3.100.252.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/11349/934124/aws-toolkit-jetbrains-standalone-3.102.252.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/11349/934124/aws-toolkit-jetbrains-standalone-3.102.252.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip"
       },
       "name": "aws-toolkit"
     },
@@ -1074,11 +1074,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip"
       },
       "name": "vscode-keymap"
     },
@@ -1105,11 +1105,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip"
       },
       "name": "eclipse-keymap"
     },
@@ -1136,11 +1136,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip"
       },
       "name": "rainbow-csv"
     },
@@ -1167,11 +1167,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip"
       },
       "name": "visual-studio-keymap"
     },
@@ -1198,11 +1198,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip"
       },
       "name": "indent-rainbow"
     },
@@ -1229,11 +1229,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip"
       },
       "name": "protocol-buffers"
     },
@@ -1260,11 +1260,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "253.29346.140": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "253.29346.141": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.142": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "253.29346.143": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "253.29346.144": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "253.29346.151": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
+        "253.29346.170": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "253.30387.127": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
       },
       "name": "darcula-pitch-black"
     },
@@ -1291,11 +1291,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "253.29346.140": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "253.29346.141": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.142": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "253.29346.143": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "253.29346.144": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "253.29346.151": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar"
+        "253.29346.170": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "253.30387.127": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar"
       },
       "name": "mario-progress-bar"
     },
@@ -1322,11 +1322,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "253.29346.140": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "253.29346.141": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.142": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "253.29346.143": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "253.29346.144": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "253.29346.151": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar"
+        "253.29346.170": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "253.30387.127": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar"
       },
       "name": "which-key"
     },
@@ -1345,19 +1345,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip"
       },
       "name": "extra-toolwindow-colorful-icons"
     },
@@ -1376,19 +1376,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip"
       },
       "name": "github-copilot--your-ai-pair-programmer"
     },
@@ -1415,11 +1415,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
       },
       "name": "netbeans-6-5-keymap"
     },
@@ -1438,19 +1438,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip"
       },
       "name": "catppuccin-theme"
     },
@@ -1477,11 +1477,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip"
       },
       "name": "codeglance-pro"
     },
@@ -1500,19 +1500,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "252.28238.7": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.28294.337": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.28294.432": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.138": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.139": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.140": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.141": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.142": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.143": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.144": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.151": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar",
-        "253.29346.170": "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar"
+        "252.28238.29": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.28294.337": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.28294.432": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.138": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.139": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.140": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.141": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.143": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.144": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.151": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.29346.170": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar",
+        "253.30387.127": "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar"
       },
       "name": "gerry-themes"
     },
@@ -1539,11 +1539,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip"
       },
       "name": "better-direnv"
     },
@@ -1570,11 +1570,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip"
       },
       "name": "mermaid"
     },
@@ -1601,11 +1601,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip"
       },
       "name": "ferris"
     },
@@ -1632,11 +1632,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/21667/913438/code-complexity-plugin-1.6.4.zip"
       },
       "name": "code-complexity"
     },
@@ -1663,11 +1663,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip"
       },
       "name": "developer-tools"
     },
@@ -1698,8 +1698,8 @@
         "rust-rover"
       ],
       "builds": {
-        "253.29346.139": "https://plugins.jetbrains.com/files/22407/916786/intellij-rust-253.29346.139.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/22407/916786/intellij-rust-253.29346.139.zip"
+        "253.29346.139": "https://plugins.jetbrains.com/files/22407/932616/intellij-rust-253.29346.361.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/22407/932616/intellij-rust-253.29346.361.zip"
       },
       "name": "rust"
     },
@@ -1718,19 +1718,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip"
       },
       "name": "continue"
     },
@@ -1757,11 +1757,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip"
       },
       "name": "gitlab"
     },
@@ -1780,19 +1780,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip"
       },
       "name": "catppuccin-icons"
     },
@@ -1819,11 +1819,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip"
       },
       "name": "mermaid-chart"
     },
@@ -1850,11 +1850,11 @@
         "253.29346.139": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "253.29346.140": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "253.29346.141": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "253.29346.143": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "253.29346.144": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
         "253.29346.151": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip"
+        "253.29346.170": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip"
       },
       "name": "oxocarbon"
     },
@@ -1873,19 +1873,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip"
       },
       "name": "extra-ide-tweaks"
     },
@@ -1904,19 +1904,19 @@
         "webstorm"
       ],
       "builds": {
-        "252.28238.29": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "252.28238.7": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.28294.337": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.28294.432": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.138": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.139": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.140": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.141": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.142": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.143": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.144": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.151": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
-        "253.29346.170": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip"
+        "252.28238.29": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.28294.337": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.28294.432": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.138": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.139": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.140": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.141": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.143": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.144": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.151": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.29346.170": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip",
+        "253.30387.127": "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip"
       },
       "name": "extra-tools-pack"
     },
@@ -1964,25 +1964,26 @@
         "253.29346.139": null,
         "253.29346.140": null,
         "253.29346.141": null,
-        "253.29346.142": null,
         "253.29346.143": null,
         "253.29346.144": null,
         "253.29346.151": null,
-        "253.29346.170": null
+        "253.29346.170": null,
+        "253.30387.127": null
       },
       "name": "markdtask"
     }
   },
   "files": {
-    "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip": "sha256-jk5JisClylJCL6PdQIUC5pyKb9ccEYJl7T7AyAkAkEE=",
+    "https://plugins.jetbrains.com/files/10037/940650/intellij-csv-validator-4.2.0.zip": "sha256-g6MZdBpGOsJrwBVh/pUw39zS1746ItKA9H78wKDdQf0=",
     "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip": "sha256-MOW8OwMdeBKr9jsc2lWnuiRRkmbg7rSUsKbZMftKzHU=",
     "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip": "sha256-25vtwXuBNiYL9E0pKG4dqJDkwX1FckAErdqRPKXybQA=",
     "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip": "sha256-GO0bXJsHx9O1A6M9NUCv9m4JwKHs5plwSssgx+InNqE=",
+    "https://plugins.jetbrains.com/files/10481/927382/intellij-hocon-2026.1.1.zip": "sha256-UepvdlZMZcL16JHnyvAZXS+5Xr/a6xZgSz4vDmJLKA0=",
     "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip": "sha256-XKv4jEKOk2O++VdHycGoLgICsusULbWRlQ0J5p+KgAE=",
     "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip": "sha256-L5Minmw5GvCvf2axo6+jLoQj8i8pOlW+wEz79MvrQ9g=",
-    "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip": "sha256-/PC7wIs/zmiBGnqOtvWchFH2+QvmPNizOzNQU22vEZg=",
-    "https://plugins.jetbrains.com/files/11349/909846/aws-toolkit-jetbrains-standalone-3.100.252.zip": "sha256-OZW4FJHlwzHKcdMP2CAP0zT1F6jOYhUfivJ5gyNgrgE=",
-    "https://plugins.jetbrains.com/files/11349/909880/aws-toolkit-jetbrains-standalone-3.100.253.zip": "sha256-LqzMbEDcsFijUS+DJn1ry35ze9vfFpW+JPmynG/UreM=",
+    "https://plugins.jetbrains.com/files/11058/937839/Extra_Icons-2026.1.2.zip": "sha256-WTCjgK4L5PXgoaLqBbKe/hJ8tvgJxbPDdPRd5qENoMk=",
+    "https://plugins.jetbrains.com/files/11349/934124/aws-toolkit-jetbrains-standalone-3.102.252.zip": "sha256-lOwW3xCZ4uIm8smEb4ALcHF6saFXLFH7LcLHAziY03Q=",
+    "https://plugins.jetbrains.com/files/11349/934128/aws-toolkit-jetbrains-standalone-3.102.253.zip": "sha256-Eumob1qcXErt0nRUMW3JbJjQOLfhjBDU7hmNmninh0A=",
     "https://plugins.jetbrains.com/files/12024/899101/ReSharperPlugin.CognitiveComplexity-2025.3.0.zip": "sha256-KNhVP1oRU8qj96EK8UxafLtPWcnRdJwQXmsgmQ82Pbc=",
     "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip": "sha256-V3Vk6UYLUSiSmypD+g0DCX1sPw3/wZqvLxFhbkTqY34=",
     "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip": "sha256-rJI9k6Cqj89aWmTrZ6Eozf8Qv2cMdYuC3/yXBdRPwHY=",
@@ -1992,21 +1993,21 @@
     "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip": "sha256-5qDjLRMNwn+1QVN8cKUYlakQ8aBRiTyGuA7se3l9BI0=",
     "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip": "sha256-PFlgX7R2/mN62tQZWPaGORRHwdpGyiRAhw95ybReZCc=",
     "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip": "sha256-eKwDE+PMtYhrGbDDZPS5cimssH+1xV4GF6RXXg/3urU=",
-    "https://plugins.jetbrains.com/files/1347/918481/scala-intellij-bin-2025.3.26.zip": "sha256-wU1DNK5m1UH/L6iAUBnm1Mfv1D/Luz4SUmnvjdf/pso=",
     "https://plugins.jetbrains.com/files/1347/918482/scala-intellij-bin-2025.2.51.zip": "sha256-VDP5+x7UcdD6Jw8rablIEpD8RWGB7LfKeDXtgTauSPA=",
+    "https://plugins.jetbrains.com/files/1347/943891/scala-intellij-bin-2025.3.28.zip": "sha256-2s2xmbSaL1OzObeXMipdc3HEaJRgoQk6leLUrs6mUOc=",
     "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip": "sha256-WK9ukN6g2tCmeljFXwv3F+xFI/VZKlIeFs8DXqPcIKA=",
     "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip": "sha256-XFngadW3SnrxxO4BYogZZfsMjjEu4MBLSmF5Wm9ETrk=",
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
     "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar": "sha256-mB09zvUg1hLXl9lgW1NEU+DyVel1utZv6s+mFykckYY=",
     "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar": "sha256-Qujmu2j8nrgkbsRc+ei/musrNAI1UPC3vhwIjv53zxY=",
     "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip": "sha256-upipz12aBnfW5I+IpO7FFmrSyQNTqNWxYn4Bghu4LV4=",
-    "https://plugins.jetbrains.com/files/164/909533/IdeaVIM-2.28.0.zip": "sha256-gbldn7jiZTo/U6/jzXUuLjOE/CZfhLV1WPGmydeFM+4=",
-    "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip": "sha256-UvUbaEH7qa7mCvSbj69np3WMu0J+tjiHSrv1hn81lPo=",
-    "https://plugins.jetbrains.com/files/17718/911423/github-copilot-intellij-1.5.62-243.zip": "sha256-wko62wGlm1yAnNQ3wDJV2QTf/R5TJHmrqNHFDyY/cIY=",
+    "https://plugins.jetbrains.com/files/164/948739/IdeaVIM-2.29.0.zip": "sha256-8aSvrmyLOnHt2s/9KIeiVSRhOhVIXkZ8/1aBbvmKcWQ=",
+    "https://plugins.jetbrains.com/files/16604/937837/Extra_ToolWindow_Colorful_Icons_Subscription-2026.1.2.zip": "sha256-EndOcECQl1W3G7JnTCD0UcKt5OxbFsSCbzZ1+dLoJow=",
+    "https://plugins.jetbrains.com/files/17718/949506/github-copilot-intellij-1.5.64-243.zip": "sha256-ZVFOggoRj1Qy0yF6DKg+2FvqIueJa84YvFPoGxBgg4c=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
-    "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip": "sha256-F37RoWSV96ofEw7ckvhSS4nHaXUJOBuWecEhzaH2Zk4=",
+    "https://plugins.jetbrains.com/files/18682/950662/Catppuccin_Theme-3.5.3.zip": "sha256-is29oJbJo8q0cZUQ4L8Q6pUNcIaYDogglOeOqRCQyDg=",
     "https://plugins.jetbrains.com/files/18824/916605/CodeGlancePro-2.0.2-signed.zip": "sha256-ht7dEijHexQYEGNuoVjEAMZCDGXt8xlN5zjKnttdJyA=",
-    "https://plugins.jetbrains.com/files/18922/913174/GerryThemes.jar": "sha256-ZsIniBwGy/8QRDgGa1NlFiI4DYyC53gnz/FRThsZkfE=",
+    "https://plugins.jetbrains.com/files/18922/953827/GerryThemes.jar": "sha256-3bXs8JkMVevtzDCUysxOKw5Io3IblKpU0BAZs3N/bCw=",
     "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip": "sha256-hoFfIid7lClHDiT+ZH3H+tFSvWYb1tSRZH1iif+kWrM=",
     "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip": "sha256-QTh77pyi4lh7V0DGPFx9kERjFCop219d76wTDwD0SYY=",
     "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip": "sha256-N66Bh0AwHmg5N9PNguRAGtpJ/dLMWMp3rxjTgz9poFo=",
@@ -2016,21 +2017,22 @@
     "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip": "sha256-lOPUSxlbgagD0SuXTw+fEdwTxxfUHP1Kl6L+u/oa4fs=",
     "https://plugins.jetbrains.com/files/21962/899641/clouds-docker-gateway-253.28294.218.zip": "sha256-qrcvzWEQ9GgnePriIFwdcEDJcCQhz2bjJz1OjomGfkc=",
     "https://plugins.jetbrains.com/files/21962/915488/clouds-docker-gateway-253.29346.125.zip": "sha256-+eNO/llnAOUng1SmMOOi2gd6BvX277tmYwl9rsivOQo=",
-    "https://plugins.jetbrains.com/files/22407/916786/intellij-rust-253.29346.139.zip": "sha256-If2aX+tJmUycqVu909AMOrTrUJD80O7kAN5dMlr3TIg=",
-    "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip": "sha256-4nfUc4ftZB5aQO3gHB+D6HYIyDetqOs9S/W4cdai9ZU=",
+    "https://plugins.jetbrains.com/files/22407/932616/intellij-rust-253.29346.361.zip": "sha256-YxW8Rpy/wLRz6oPG/d4GI0xgPYYlo2R+EG+PBWVa+5A=",
+    "https://plugins.jetbrains.com/files/22707/941688/continue-intellij-extension-1.0.59.zip": "sha256-rv0DiHRZxxnzCR4krJs04yPW/SRVNFPQX3XSwdQ9E/g=",
     "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip": "sha256-OFwBVKhRgxBlNpvDJU/L5rGzuDClFKEkrhpH7g6mY+4=",
     "https://plugins.jetbrains.com/files/22857/907468/vcs-gitlab-253.28294.325.zip": "sha256-E1WbqzQGk3hnasxS+m85r7eHI+QUzRoAZb1OWhMrRbI=",
     "https://plugins.jetbrains.com/files/22857/911693/vcs-gitlab-253.29346.50.zip": "sha256-sE+KZViUfMH2s32RrOD2jvFvTxK/pZlx0gMSIT6I2dk=",
-    "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip": "sha256-fE0M8jYTYVIC0bbBDY9fWB+mgGcVIFkeee0VTAMXt2E=",
+    "https://plugins.jetbrains.com/files/23029/950679/Catppuccin_Icons-1.13.1.zip": "sha256-x/4vJKI+Y8LKWhYC7lx73zIAWwppT5Qma+GU/Pb9iYg=",
     "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip": "sha256-ssaSY1I6FopLBgVKHUyjBrqzxHLSuI/swtDfQWJ7gxU=",
     "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip": "sha256-9Wg9In1YeoeIg//jJy1GXEeziFPusKPLMZlIHbFioL0=",
-    "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip": "sha256-xH4x7QdOfEJEDDTfioz8oKCRJ1KFk0X2jRhlEiFV5+Y=",
-    "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip": "sha256-/7NpzC+WSlbWNvenqp761LFJVMAcxMw3esVct0s2Y+8=",
+    "https://plugins.jetbrains.com/files/23927/940548/Extra_IDE_Tweaks_Subscription-2026.1.3.zip": "sha256-qbZmQAXsdmzy+ip+CReQDFGUf0RczfssF7sHeZwEEik=",
+    "https://plugins.jetbrains.com/files/24559/940550/Extra_Tools_Pack-2026.1.3.zip": "sha256-Ak+6D/P4Q7QaCozcouOGwR/d4vZXZM2HmJP+yKzUDNU=",
     "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip": "sha256-iWKLgk+eWhUmv/lH9+B2HI97d++EYvLwGgtRsJf4aSE=",
     "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip": "sha256-cBlLj/EjQlntN/tlY+yw+Yp0rxNrQSm8D9+N/gE6+II=",
     "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip": "sha256-ou7v0fFwJiRMCNyQkxcRC3M7bDR0EsXQVXB7vwebtIM=",
     "https://plugins.jetbrains.com/files/6954/907470/Kotlin-253.28294.325-IJ.zip": "sha256-WY8wyDU1Vl9hJbD3+ZNIohh6/iHAI2T2Hxuo/zsWACA=",
     "https://plugins.jetbrains.com/files/6954/911712/Kotlin-253.29346.50-IJ.zip": "sha256-Lq58RIC1Qrt+6OOTDcXRPVjdpNSR2+kuqHLVBgVRG1M=",
+    "https://plugins.jetbrains.com/files/6954/939222/Kotlin-253.30387.90-IJ.zip": "sha256-sPNGOc6m2uA2uY7jSNxoaqqOFEnrSKTJ4r8MHlK1zXM=",
     "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip": "sha256-29ARoz8vHdMjjbv+yxvbzY2/LLbJ6GWwwMjaNT2P2cI=",
     "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip": "sha256-x8lC/XCddoW3W3etNACfAakEopCkku1Nj5u0G92XQ2Q=",
     "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip": "sha256-BW47ZEUINVnhV0RZ1np7Dkf3lfyrtKoZ9ej/SVct2Xs=",
@@ -2040,19 +2042,22 @@
     "https://plugins.jetbrains.com/files/7179/922461/MavenHelper-5.0.0-IJ2025.1.zip": "sha256-YNk/opJGeKqxk4/f9MPFzrCrXnOXASi5zUEROi68LZk=",
     "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip": "sha256-yudu3+5U30RpvSW3k/1hlosM+p9tpat/DTMz7ZP78/c=",
     "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip": "sha256-2OA+5HIBQaWDrINu+GpEzZIUQmGO/ShMxQkdjLNWlBI=",
-    "https://plugins.jetbrains.com/files/7219/911329/Symfony_Plugin-2025.1.282.zip": "sha256-kw/cDYuDQJGh3Mop/tXnWl7TuOl8gO4h2rMB8GWJ9Lk=",
+    "https://plugins.jetbrains.com/files/7212/932646/cucumber-java-253.30387.20.zip": "sha256-KeyBSwDj41M9ed9TOx5OO++NwSXjRYv+sP0ox0HWv8E=",
+    "https://plugins.jetbrains.com/files/7219/941667/Symfony_Plugin-2026.1.286.zip": "sha256-pO4GGc3MYRsyGscbLs9Z3eh9DLLlgTpA6dCTP8T247w=",
     "https://plugins.jetbrains.com/files/7320/909205/PHP_Annotations-12.0.2.zip": "sha256-ntG2JdHcGLijDdYCKUsfQgEvvq7ft0qrB3+3C73Lw8U=",
     "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip": "sha256-yiKr/0dJWFn4nZoaKEUUsGzFif63DX3j8mpAvujDbGQ=",
     "https://plugins.jetbrains.com/files/7322/908768/python-ce-253.28294.334.zip": "sha256-cJhsssxkD4KEZD+HofJ9Um2PPCRFym19/JfRGa1rTCI=",
-    "https://plugins.jetbrains.com/files/7322/915705/python-ce-253.29346.138.zip": "sha256-3GnoA5rpdvqYf9bxn07Q6nicVXFYaDK4CTdm8YUXgP8=",
+    "https://plugins.jetbrains.com/files/7322/928110/python-ce-253.29346.240.zip": "sha256-M0oLD1HFT5ep7jVIxZOSG5IEvAbq76vyXD0vJs+t3cA=",
+    "https://plugins.jetbrains.com/files/7322/939236/python-ce-253.30387.90.zip": "sha256-WITOSCKOt5ZALqXkK4cjwmylYNVe9Wx4i281GdYmM1I=",
     "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip": "sha256-k2nL2OupoiqQHkLAauo/bLJ2hQ5HVAXrGEQMkVel0eE=",
-    "https://plugins.jetbrains.com/files/7391/922666/asciidoctor-intellij-plugin-0.45.2.zip": "sha256-vYfiMVZCkE4f5R0HbicY9NKWlY9pGcjc+9qvf2Eyjzo=",
+    "https://plugins.jetbrains.com/files/7391/924106/asciidoctor-intellij-plugin-0.45.3.zip": "sha256-CKdJiXc5EN5lyJIeuj1TQE6kgqKGER9QW8PTf9QZh6Q=",
     "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar": "sha256-DobKZKokueqq0z75d2Fo3BD8mWX9+LpGdT9C7Eu2fHc=",
     "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip": "sha256-GJfaRzhKVqXK1boiqUi6TDfPIJ8YymG/vqbY3jau5sI=",
-    "https://plugins.jetbrains.com/files/7499/910684/gittoolbox-600.2.1_253-signed.zip": "sha256-49nmyhcCTR55JNF6xr6Xc9xZf+M9xlegrlXeLchUU0M=",
+    "https://plugins.jetbrains.com/files/7499/942219/gittoolbox-600.2.2_253-signed.zip": "sha256-myGeT+v5U7iLBw9PjH4hQ4omge9e7OTJNPjZm/SRePc=",
     "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip": "sha256-fhilgn6yBEgcUzTnXarAMTZ8n4WIKbtNZKVl/UP6rd4=",
     "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip": "sha256-if3/c8ouuohfFsl2h1pMaF8K2M32XqXsvfmMaiLw5gM=",
     "https://plugins.jetbrains.com/files/7724/915492/clouds-docker-impl-253.29346.125.zip": "sha256-bUIneHULrwHnb4dqiEAuBchZhXrHfygTMkd8JXrlWwA=",
+    "https://plugins.jetbrains.com/files/7724/934041/clouds-docker-impl-253.30387.30.zip": "sha256-PVxwByxWk5o4E4pXFrf59UhJFW8vKjSWBpQMYJCzJsA=",
     "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip": "sha256-wN3+7++f6i0MvEmOTiWZgAW1QzM5HiD7jSAMS8jWC5s=",
     "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip": "sha256-DJmS4fPsP2bMtfcl8caAHW5btU8r+loLuVzkLXXyACs=",
     "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip": "sha256-/27gkG8jrj1lIaOkNMopb8G/RB1ecvgU4WJJ1iZbXjU=",
@@ -2064,9 +2069,8 @@
     "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip": "sha256-JShheBoOBiWM9HubMUJvBn4H3DnWykvqPyrmetaCZiM=",
     "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip": "sha256-y66kYTYD+R9Sert2JHWGwFFIgc5UJTssZrjgvzOjljk=",
     "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip": "sha256-oaiOnF8IO/RrFG3d08kg3lsXp9V1M8c6eAir+XIcIS4=",
-    "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip": "sha256-N0DNEtF3FDcRirfjfSCCVUbDIA4SB35F/9XY1tPXXmg=",
-    "https://plugins.jetbrains.com/files/9525/909501/dotenv-253.28294.351.zip": "sha256-Qa3UEr5kIklJF1ByqJmelmfHI31i/4aEzJKWnLz4uAA=",
-    "https://plugins.jetbrains.com/files/9525/918427/dotenv-253.29346.157.zip": "sha256-KqCZc2jzxfS6/z193jJipGd2TaTlqk2hmm+CBAYISKk=",
+    "https://plugins.jetbrains.com/files/9525/932605/dotenv-253.29346.379.zip": "sha256-PGIeXCZChYRvj6YXY75J4N9HlRm2JYYuCNrz5yjHJ64=",
+    "https://plugins.jetbrains.com/files/9525/952937/dotenv-253.30387.193.zip": "sha256-47XUN1BH1Oe4Kks37jzs8Rwxd3RuIehRzeFBGajB9e0=",
     "https://plugins.jetbrains.com/files/9568/902520/go-plugin-253.28294.251.zip": "sha256-d0MAjfOm+B9u/LRldc55QXnIpWrqqjlJaWhNP8rwmSY=",
     "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar": "sha256-X9aLM7fhdnsDV0A5v5sEHlKQxaCb6YnjvVDe64Lz60o=",
     "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip": "sha256-Mzmmq0RzMKZeKfBSo7FHvzeEtPGIrwqEDLAONQEsR1M=",
