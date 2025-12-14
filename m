From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.plugins: update
Date: Sun, 14 Dec 2025 20:59:52 +0000
Message-ID: <470841.patch.95bbd84cd7d9@nixpkgs.nixlore.dev>
In-Reply-To: <470841@nixpkgs.nixlore.dev>
References: <470841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470841/commits/95bbd84cd7d9b277da5ae0877989331b33833826
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58449d5262bfa14eee09d0a60a29bb282be0bda9)
---
 .../editors/jetbrains/plugins/plugins.json    | 1395 ++++++++---------
 1 file changed, 693 insertions(+), 702 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 2516ade99a4f..613e3fd2e699 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -18,16 +18,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip"
       },
       "name": "ideavim"
     },
@@ -36,18 +36,16 @@
         "idea-ultimate"
       ],
       "builds": {
-        "252.27397.103": "https://plugins.jetbrains.com/files/631/882374/python-252.27397.103.zip"
+        "252.28238.7": "https://plugins.jetbrains.com/files/631/896618/python-252.28238.7.zip"
       },
       "name": "python"
     },
     "1347": {
       "compatible": [
-        "idea-community",
         "idea-ultimate"
       ],
       "builds": {
-        "251.25410.129": null,
-        "252.27397.103": "https://plugins.jetbrains.com/files/1347/882283/scala-intellij-bin-2025.2.48.zip"
+        "252.28238.7": "https://plugins.jetbrains.com/files/1347/882283/scala-intellij-bin-2025.2.48.zip"
       },
       "name": "scala"
     },
@@ -69,16 +67,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/2162/820000/StringManipulation-9.16.0.zip"
       },
       "name": "stringmanipulation"
     },
@@ -100,16 +98,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/6884/711128/handlebars-251.23774.318.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/6884/889746/handlebars-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip"
       },
       "name": "handlebars-mustache"
     },
@@ -131,16 +129,16 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": "https://plugins.jetbrains.com/files/6954/861041/Kotlin-252.26199.169-IJ.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/6954/870901/Kotlin-252.26830.84-IJ.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/6954/889899/Kotlin-253.28294.51-IJ.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/6954/902627/Kotlin-253.28294.251-IJ.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/6954/902627/Kotlin-253.28294.251-IJ.zip"
       },
       "name": "kotlin"
     },
@@ -162,16 +160,16 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": null,
-        "252.26830.46": "https://plugins.jetbrains.com/files/6981/871946/ini-252.26830.99.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/6981/889727/ini-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip"
       },
       "name": "ini"
     },
@@ -193,16 +191,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip"
       },
       "name": "acejump"
     },
@@ -224,16 +222,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip"
       },
       "name": "grep-console"
     },
@@ -255,16 +253,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7177/711086/fileWatcher-251.23774.318.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7177/889979/fileWatcher-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip"
       },
       "name": "file-watchers"
     },
@@ -275,7 +273,7 @@
       ],
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7179/767851/MavenHelper-4.30.0-IJ2022.2.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7179/767851/MavenHelper-4.30.0-IJ2022.2.zip"
+        "252.28238.7": "https://plugins.jetbrains.com/files/7179/767851/MavenHelper-4.30.0-IJ2022.2.zip"
       },
       "name": "maven-helper"
     },
@@ -295,18 +293,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/7212/711023/cucumber-java-251.23774.318.zip",
+        "251.25410.129": null,
         "252.26199.587": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7212/889840/cucumber-java-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip"
       },
       "name": "cucumber-for-java"
     },
@@ -316,8 +314,8 @@
         "phpstorm"
       ],
       "builds": {
-        "252.27397.103": "https://plugins.jetbrains.com/files/7219/770179/Symfony_Plugin-2025.1.280.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7219/770179/Symfony_Plugin-2025.1.280.zip"
+        "252.28238.7": "https://plugins.jetbrains.com/files/7219/770179/Symfony_Plugin-2025.1.280.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7219/770179/Symfony_Plugin-2025.1.280.zip"
       },
       "name": "symfony-plugin"
     },
@@ -327,8 +325,8 @@
         "phpstorm"
       ],
       "builds": {
-        "252.27397.103": "https://plugins.jetbrains.com/files/7320/855846/PHP_Annotations-12.0.1.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7320/855846/PHP_Annotations-12.0.1.zip"
+        "252.28238.7": "https://plugins.jetbrains.com/files/7320/855846/PHP_Annotations-12.0.1.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7320/855846/PHP_Annotations-12.0.1.zip"
       },
       "name": "php-annotations"
     },
@@ -346,14 +344,14 @@
       ],
       "builds": {
         "251.25410.129": null,
-        "252.26830.46": "https://plugins.jetbrains.com/files/7322/866568/python-ce-252.26830.24.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7322/889972/python-ce-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7322/902662/python-ce-253.28294.251.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7322/902662/python-ce-253.28294.251.zip"
       },
       "name": "python-community-edition"
     },
@@ -375,16 +373,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7391/880451/asciidoctor-intellij-plugin-0.45.1.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7391/880451/asciidoctor-intellij-plugin-0.45.1.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7391/880451/asciidoctor-intellij-plugin-0.45.1.zip"
       },
       "name": "asciidoc"
     },
@@ -406,16 +404,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
         "252.26199.587": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar"
       },
       "name": "wakatime"
     },
@@ -437,16 +435,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7499/877840/gittoolbox-600.2.0_253-signed.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7499/877840/gittoolbox-600.2.0_253-signed.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7499/877840/gittoolbox-600.2.0_253-signed.zip"
       },
       "name": "gittoolbox"
     },
@@ -468,16 +466,16 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": null,
-        "252.26830.46": "https://plugins.jetbrains.com/files/7724/871939/clouds-docker-impl-252.26830.99.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/7724/891767/clouds-docker-impl-253.28294.90.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip"
       },
       "name": "docker"
     },
@@ -499,16 +497,16 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/8097/889919/graphql-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip"
       },
       "name": "graphql"
     },
@@ -529,15 +527,15 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": null,
-        "252.26830.46": null,
-        "252.27397.100": null,
-        "252.27397.103": null,
-        "252.27397.106": null,
-        "252.27397.109": null,
-        "252.27397.112": null,
-        "252.27397.114": null,
-        "252.27397.92": null,
-        "253.28294.88": null
+        "252.28238.10": null,
+        "252.28238.22": null,
+        "252.28238.29": null,
+        "252.28238.3": null,
+        "252.28238.32": null,
+        "252.28238.7": null,
+        "252.28238.9": null,
+        "253.28294.237": null,
+        "253.28294.259": null
       },
       "name": "-deprecated-rust"
     },
@@ -558,15 +556,15 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": null,
-        "252.26830.46": null,
-        "252.27397.100": null,
-        "252.27397.103": null,
-        "252.27397.106": null,
-        "252.27397.109": null,
-        "252.27397.112": null,
-        "252.27397.114": null,
-        "252.27397.92": null,
-        "253.28294.88": null
+        "252.28238.10": null,
+        "252.28238.22": null,
+        "252.28238.29": null,
+        "252.28238.3": null,
+        "252.28238.32": null,
+        "252.28238.7": null,
+        "252.28238.9": null,
+        "253.28294.237": null,
+        "253.28294.259": null
       },
       "name": "-deprecated-rust-beta"
     },
@@ -588,16 +586,16 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": null,
-        "252.26830.46": "https://plugins.jetbrains.com/files/8195/871151/toml-252.26830.93.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/8195/891234/toml-253.28294.86.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/8195/902852/toml-253.28294.252.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/8195/902852/toml-253.28294.252.zip"
       },
       "name": "toml"
     },
@@ -607,8 +605,8 @@
         "idea-ultimate"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/8327/809293/Minecraft_Development-2025.1-1.8.6.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/8327/809294/Minecraft_Development-2025.2-1.8.6.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/8327/900914/Minecraft_Development-2025.1-1.8.10.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/8327/900915/Minecraft_Development-2025.2-1.8.10.zip"
       },
       "name": "minecraft-development"
     },
@@ -630,16 +628,16 @@
       "builds": {
         "251.25410.129": null,
         "252.26199.587": "https://plugins.jetbrains.com/files/8554/854483/featuresTrainer-252.26199.84.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip"
       },
       "name": "ide-features-trainer"
     },
@@ -661,16 +659,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip"
       },
       "name": "nixidea"
     },
@@ -690,18 +688,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/9164/710996/gherkin-251.23774.318.zip",
+        "251.25410.129": null,
         "252.26199.587": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/9164/889873/gherkin-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip"
       },
       "name": "gherkin"
     },
@@ -723,16 +721,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/9525/711041/dotenv-251.23774.318.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/9525/889789/dotenv-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/9525/899604/dotenv-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/9525/899604/dotenv-253.28294.218.zip"
       },
       "name": "-env-files"
     },
@@ -742,8 +740,8 @@
         "idea-ultimate"
       ],
       "builds": {
-        "252.27397.100": "https://plugins.jetbrains.com/files/9568/882349/go-plugin-252.27397.103.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/9568/882349/go-plugin-252.27397.103.zip"
+        "252.28238.32": "https://plugins.jetbrains.com/files/9568/882349/go-plugin-252.27397.103.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9568/882349/go-plugin-252.27397.103.zip"
       },
       "name": "go"
     },
@@ -764,17 +762,17 @@
       ],
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/9707/702581/ANSI_Highlighter_Premium-25.1.5.jar",
-        "252.26199.587": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.26830.46": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.100": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.103": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.106": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.109": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.112": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.114": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.133": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "252.27397.92": "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar",
-        "253.28294.88": null
+        "252.26199.587": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.10": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.22": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.28": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.29": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.3": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.32": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "252.28238.9": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "253.28294.237": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar",
+        "253.28294.259": "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar"
       },
       "name": "ansi-highlighter-premium"
     },
@@ -796,16 +794,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip"
       },
       "name": "key-promoter-x"
     },
@@ -827,16 +825,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip"
       },
       "name": "randomness"
     },
@@ -858,16 +856,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/10037/851933/intellij-csv-validator-4.1.0.zip"
       },
       "name": "csv-editor"
     },
@@ -889,16 +887,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/10080/887330/intellij-rainbow-brackets-2025.3.6.zip"
       },
       "name": "rainbow-brackets"
     },
@@ -920,16 +918,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/10312/581013/dotplugin-1.5.4.zip"
       },
       "name": "dot-language"
     },
@@ -951,16 +949,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip"
       },
       "name": "hocon"
     },
@@ -981,15 +979,15 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/10581/711019/go-template-251.23774.318.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/10581/889752/go-template-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip"
       },
       "name": "go-template"
     },
@@ -1009,18 +1007,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip"
       },
       "name": "extra-icons"
     },
@@ -1040,18 +1038,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/11349/879073/aws-toolkit-jetbrains-standalone-3.97.251.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip",
-        "253.28294.88": null
+        "251.25410.129": "https://plugins.jetbrains.com/files/11349/897577/aws-toolkit-jetbrains-standalone-3.99.251.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/11349/897575/aws-toolkit-jetbrains-standalone-3.99.253.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/11349/897575/aws-toolkit-jetbrains-standalone-3.99.253.zip"
       },
       "name": "aws-toolkit"
     },
@@ -1060,7 +1058,7 @@
         "rider"
       ],
       "builds": {
-        "253.28294.88": "https://plugins.jetbrains.com/files/12024/834783/ReSharperPlugin.CognitiveComplexity-2025.2.0.zip"
+        "253.28294.237": "https://plugins.jetbrains.com/files/12024/899101/ReSharperPlugin.CognitiveComplexity-2025.3.0.zip"
       },
       "name": "cognitivecomplexity"
     },
@@ -1082,16 +1080,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/12062/711097/keymap-vscode-251.23774.318.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/12062/889778/keymap-vscode-253.28294.51.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip"
       },
       "name": "vscode-keymap"
     },
@@ -1113,16 +1111,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/12559/711714/keymap-eclipse-251.23774.329.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/12559/891762/keymap-eclipse-253.28294.90.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip"
       },
       "name": "eclipse-keymap"
     },
@@ -1144,16 +1142,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip"
       },
       "name": "rainbow-csv"
     },
@@ -1175,16 +1173,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/13017/711726/keymap-visualStudio-251.23774.329.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/13017/891738/keymap-visualStudio-253.28294.90.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip"
       },
       "name": "visual-studio-keymap"
     },
@@ -1206,16 +1204,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip"
       },
       "name": "indent-rainbow"
     },
@@ -1235,18 +1233,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/14004/711000/protoeditor-251.23774.318.zip",
+        "251.25410.129": null,
         "252.26199.587": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/14004/891226/protoeditor-253.28294.86.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip"
       },
       "name": "protocol-buffers"
     },
@@ -1268,16 +1266,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
         "252.26199.587": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.26830.46": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.100": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.103": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.106": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.109": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.112": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.114": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.133": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "252.27397.92": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
-        "253.28294.88": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
+        "252.28238.10": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.22": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.28": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.29": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.3": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.32": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "252.28238.9": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "253.28294.237": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar",
+        "253.28294.259": "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar"
       },
       "name": "darcula-pitch-black"
     },
@@ -1299,16 +1297,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
         "252.26199.587": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.26830.46": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.100": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.103": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.106": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.109": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.112": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.114": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.133": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "252.27397.92": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
-        "253.28294.88": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar"
+        "252.28238.10": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.22": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.28": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.29": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.3": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.32": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "252.28238.9": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "253.28294.237": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar",
+        "253.28294.259": "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar"
       },
       "name": "mario-progress-bar"
     },
@@ -1330,16 +1328,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
         "252.26199.587": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.26830.46": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.100": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.103": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.106": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.109": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.112": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.114": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.133": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "252.27397.92": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
-        "253.28294.88": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar"
+        "252.28238.10": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.22": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.28": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.29": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.3": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.32": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "252.28238.9": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "253.28294.237": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar",
+        "253.28294.259": "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar"
       },
       "name": "which-key"
     },
@@ -1359,18 +1357,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip"
       },
       "name": "extra-toolwindow-colorful-icons"
     },
@@ -1390,18 +1388,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip"
       },
       "name": "github-copilot--your-ai-pair-programmer"
     },
@@ -1423,16 +1421,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip"
       },
       "name": "netbeans-6-5-keymap"
     },
@@ -1454,16 +1452,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip"
       },
       "name": "catppuccin-theme"
     },
@@ -1485,16 +1483,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip"
       },
       "name": "codeglance-pro"
     },
@@ -1514,18 +1512,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.26199.587": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.26830.46": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.100": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.103": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.106": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.109": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.112": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.114": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.133": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "252.27397.92": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar",
-        "253.28294.88": "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar"
+        "251.25410.129": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.26199.587": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.10": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.22": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.28": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.29": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.3": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.32": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.7": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "252.28238.9": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "253.28294.237": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar",
+        "253.28294.259": "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar"
       },
       "name": "gerry-themes"
     },
@@ -1547,16 +1545,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip"
       },
       "name": "better-direnv"
     },
@@ -1578,16 +1576,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip"
       },
       "name": "mermaid"
     },
@@ -1609,16 +1607,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip"
       },
       "name": "ferris"
     },
@@ -1640,16 +1638,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
-        "253.28294.88": null
+        "252.28238.10": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip",
+        "253.28294.237": null,
+        "253.28294.259": null
       },
       "name": "code-complexity"
     },
@@ -1671,16 +1669,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip"
       },
       "name": "developer-tools"
     },
@@ -1696,14 +1694,14 @@
         "webstorm"
       ],
       "builds": {
-        "252.27397.100": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/21962/891736/clouds-docker-gateway-253.28294.90.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/21962/899641/clouds-docker-gateway-253.28294.218.zip"
       },
       "name": "dev-containers"
     },
@@ -1714,9 +1712,9 @@
         "rust-rover"
       ],
       "builds": {
-        "252.27397.103": "https://plugins.jetbrains.com/files/22407/887323/intellij-rust-252.27397.133.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/22407/887323/intellij-rust-252.27397.133.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/22407/887323/intellij-rust-252.27397.133.zip"
+        "252.28238.22": "https://plugins.jetbrains.com/files/22407/901523/intellij-rust-252.28238.28.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/22407/901523/intellij-rust-252.28238.28.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/22407/901523/intellij-rust-252.28238.28.zip"
       },
       "name": "rust"
     },
@@ -1736,18 +1734,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip"
       },
       "name": "continue"
     },
@@ -1768,17 +1766,17 @@
       ],
       "builds": {
         "251.25410.129": null,
-        "252.26199.587": "https://plugins.jetbrains.com/files/22857/856960/vcs-gitlab-IU-252.26199.97-IU.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/22857/891754/vcs-gitlab-253.28294.90.zip"
+        "252.26199.587": null,
+        "252.28238.10": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/22857/905872/vcs-gitlab-253.28294.259.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/22857/905872/vcs-gitlab-253.28294.259.zip"
       },
       "name": "gitlab"
     },
@@ -1800,16 +1798,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip"
       },
       "name": "catppuccin-icons"
     },
@@ -1831,16 +1829,16 @@
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
         "252.26199.587": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip"
+        "252.28238.10": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip"
       },
       "name": "mermaid-chart"
     },
@@ -1860,18 +1858,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip",
-        "253.28294.88": null
+        "251.25410.129": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip"
       },
       "name": "oxocarbon"
     },
@@ -1891,18 +1889,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip"
       },
       "name": "extra-ide-tweaks"
     },
@@ -1922,18 +1920,18 @@
         "webstorm"
       ],
       "builds": {
-        "251.25410.129": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.26199.587": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.26830.46": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.100": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.103": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.106": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.109": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.112": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.114": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.133": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "252.27397.92": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip",
-        "253.28294.88": "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip"
+        "251.25410.129": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.26199.587": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.10": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.22": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.28": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.29": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.3": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.32": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.7": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "252.28238.9": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "253.28294.237": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip",
+        "253.28294.259": "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip"
       },
       "name": "extra-tools-pack"
     },
@@ -1950,15 +1948,15 @@
         "webstorm"
       ],
       "builds": {
-        "252.26830.46": null,
-        "252.27397.100": null,
-        "252.27397.103": null,
-        "252.27397.109": null,
-        "252.27397.112": null,
-        "252.27397.114": null,
-        "252.27397.133": null,
-        "252.27397.92": null,
-        "253.28294.88": null
+        "252.28238.10": null,
+        "252.28238.22": null,
+        "252.28238.28": null,
+        "252.28238.3": null,
+        "252.28238.32": null,
+        "252.28238.7": null,
+        "252.28238.9": null,
+        "253.28294.237": null,
+        "253.28294.259": null
       },
       "name": "nix-lsp"
     },
@@ -1978,16 +1976,16 @@
       ],
       "builds": {
         "251.25410.129": "https://plugins.jetbrains.com/files/26084/804883/markdtask-2025.2.zip",
-        "252.26830.46": null,
-        "252.27397.100": null,
-        "252.27397.103": null,
-        "252.27397.106": null,
-        "252.27397.109": null,
-        "252.27397.112": null,
-        "252.27397.114": null,
-        "252.27397.133": null,
-        "252.27397.92": null,
-        "253.28294.88": null
+        "252.28238.10": null,
+        "252.28238.22": null,
+        "252.28238.28": null,
+        "252.28238.29": null,
+        "252.28238.3": null,
+        "252.28238.32": null,
+        "252.28238.7": null,
+        "252.28238.9": null,
+        "253.28294.237": null,
+        "253.28294.259": null
       },
       "name": "markdtask"
     }
@@ -1999,36 +1997,36 @@
     "https://plugins.jetbrains.com/files/10481/671222/intellij-hocon-2025.1.0.zip": "sha256-GO0bXJsHx9O1A6M9NUCv9m4JwKHs5plwSssgx+InNqE=",
     "https://plugins.jetbrains.com/files/10581/711019/go-template-251.23774.318.zip": "sha256-zX1nEdq84wwQvGhV664V5bNBPVTI4zWo306JtjXcGkE=",
     "https://plugins.jetbrains.com/files/10581/796391/go-template-252.23892.201.zip": "sha256-XKv4jEKOk2O++VdHycGoLgICsusULbWRlQ0J5p+KgAE=",
-    "https://plugins.jetbrains.com/files/10581/889752/go-template-253.28294.51.zip": "sha256-SpZAnJBO4GLA8504kdzHIgITAkTlQ9jw/YnAsnQFkrY=",
-    "https://plugins.jetbrains.com/files/11058/878842/Extra_Icons-2025.1.16.zip": "sha256-kc/C/c9zsMVO0ZrPI6XH/P9X4XaoprJxo3v9ZlWVCiw=",
-    "https://plugins.jetbrains.com/files/11349/879071/aws-toolkit-jetbrains-standalone-3.97.252.zip": "sha256-Un5ZwdJNDuR6Gkox9WiY6Ab8IY9YwBiSIogbeaYeciM=",
-    "https://plugins.jetbrains.com/files/11349/879073/aws-toolkit-jetbrains-standalone-3.97.251.zip": "sha256-QV0oxBSRsQVU+kLzRgaOSU0f7NcQPBXWHBiUvcry3KA=",
-    "https://plugins.jetbrains.com/files/12024/834783/ReSharperPlugin.CognitiveComplexity-2025.2.0.zip": "sha256-XDBmYpBpLhuLGTB8aP0csK1NBEncmMUPKWoPJx2AVao=",
+    "https://plugins.jetbrains.com/files/10581/899596/go-template-253.28294.218.zip": "sha256-L5Minmw5GvCvf2axo6+jLoQj8i8pOlW+wEz79MvrQ9g=",
+    "https://plugins.jetbrains.com/files/11058/897579/Extra_Icons-2025.1.18.zip": "sha256-/PC7wIs/zmiBGnqOtvWchFH2+QvmPNizOzNQU22vEZg=",
+    "https://plugins.jetbrains.com/files/11349/897573/aws-toolkit-jetbrains-standalone-3.99.252.zip": "sha256-Zp7ycJCXGhyIZT4XMLArFC7RFzzIJxc2NUzhvFZ076Y=",
+    "https://plugins.jetbrains.com/files/11349/897575/aws-toolkit-jetbrains-standalone-3.99.253.zip": "sha256-TGmvhR9V0qfjtUaD5COB6nHUVHTh8qPLC1MoC4AS0mY=",
+    "https://plugins.jetbrains.com/files/11349/897577/aws-toolkit-jetbrains-standalone-3.99.251.zip": "sha256-slzIkrea3pk4EEO2kFjZE8beCVGShMyquJzMvLbDCr4=",
+    "https://plugins.jetbrains.com/files/12024/899101/ReSharperPlugin.CognitiveComplexity-2025.3.0.zip": "sha256-KNhVP1oRU8qj96EK8UxafLtPWcnRdJwQXmsgmQ82Pbc=",
     "https://plugins.jetbrains.com/files/12062/711097/keymap-vscode-251.23774.318.zip": "sha256-obbLL8n6gK8oFw8NnJbdAylPHfTv4GheBDnVFOUpwL0=",
     "https://plugins.jetbrains.com/files/12062/796429/keymap-vscode-252.23892.201.zip": "sha256-V3Vk6UYLUSiSmypD+g0DCX1sPw3/wZqvLxFhbkTqY34=",
-    "https://plugins.jetbrains.com/files/12062/889778/keymap-vscode-253.28294.51.zip": "sha256-Y3x4zXyZ7iXn26/Rd4AP5DV5hoTxj51mCmZDBhPaACc=",
+    "https://plugins.jetbrains.com/files/12062/899661/keymap-vscode-253.28294.218.zip": "sha256-rJI9k6Cqj89aWmTrZ6Eozf8Qv2cMdYuC3/yXBdRPwHY=",
     "https://plugins.jetbrains.com/files/12559/711714/keymap-eclipse-251.23774.329.zip": "sha256-HC1s5FqSLVgPNKc5Wiw0RFC6KpozxmjKzbh9rS9nFwc=",
     "https://plugins.jetbrains.com/files/12559/796343/keymap-eclipse-252.23892.201.zip": "sha256-VotPAC/wcz5QveJMlgzGZktKHRpqW/KalckEMRU66cU=",
-    "https://plugins.jetbrains.com/files/12559/891762/keymap-eclipse-253.28294.90.zip": "sha256-MN+Ln7VS5340A1V5yQCoPNMT84yy/PoOX7C+4NqyC+c=",
+    "https://plugins.jetbrains.com/files/12559/899597/keymap-eclipse-253.28294.218.zip": "sha256-NpIXoB6PZe8L9uJDmA53btQ8AHQMyaDbtR40j5czb5s=",
     "https://plugins.jetbrains.com/files/12896/173977/RainbowCSV.zip": "sha256-Q+gqKG/2bHD49Xtn9MNlYJQGtNF/7tIay9F7ndi8uwA=",
     "https://plugins.jetbrains.com/files/13017/711726/keymap-visualStudio-251.23774.329.zip": "sha256-DKkgt0z/ui0bOLSbnKy51RL7+9HIqeriroi2otZ64mQ=",
     "https://plugins.jetbrains.com/files/13017/796396/keymap-visualStudio-252.23892.201.zip": "sha256-5qDjLRMNwn+1QVN8cKUYlakQ8aBRiTyGuA7se3l9BI0=",
-    "https://plugins.jetbrains.com/files/13017/891738/keymap-visualStudio-253.28294.90.zip": "sha256-YMMwxwwxrIBMnF0ljd5iHS2AJg7xiTYx4+eAdIJRpJg=",
+    "https://plugins.jetbrains.com/files/13017/899665/keymap-visualStudio-253.28294.218.zip": "sha256-PFlgX7R2/mN62tQZWPaGORRHwdpGyiRAhw95ybReZCc=",
     "https://plugins.jetbrains.com/files/13308/370912/Indent_Rainbow-2.2.0-signed.zip": "sha256-eKwDE+PMtYhrGbDDZPS5cimssH+1xV4GF6RXXg/3urU=",
     "https://plugins.jetbrains.com/files/1347/882283/scala-intellij-bin-2025.2.48.zip": "sha256-FUirdeHtISeqLDzBKNEViFg9EMqMGlh2xD9PhIMD9ZA=",
-    "https://plugins.jetbrains.com/files/14004/711000/protoeditor-251.23774.318.zip": "sha256-ZYn365EY8+VP1TKM4wBotMj1hYbSSr4J1K5oIZlE2SE=",
     "https://plugins.jetbrains.com/files/14004/796340/protoeditor-252.23892.201.zip": "sha256-WK9ukN6g2tCmeljFXwv3F+xFI/VZKlIeFs8DXqPcIKA=",
-    "https://plugins.jetbrains.com/files/14004/891226/protoeditor-253.28294.86.zip": "sha256-dSQwkaDQDyhbBv7wvtDvgb360trisZFQ6mIkDGV1fPU=",
+    "https://plugins.jetbrains.com/files/14004/899609/protoeditor-253.28294.218.zip": "sha256-XFngadW3SnrxxO4BYogZZfsMjjEu4MBLSmF5Wm9ETrk=",
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
     "https://plugins.jetbrains.com/files/14708/475401/MarioProgressBar-1.9.jar": "sha256-mB09zvUg1hLXl9lgW1NEU+DyVel1utZv6s+mFykckYY=",
     "https://plugins.jetbrains.com/files/15976/851109/IDEA_Which-Key-0.11.2.jar": "sha256-Qujmu2j8nrgkbsRc+ei/musrNAI1UPC3vhwIjv53zxY=",
     "https://plugins.jetbrains.com/files/164/835262/IdeaVIM-2.27.2.zip": "sha256-upipz12aBnfW5I+IpO7FFmrSyQNTqNWxYn4Bghu4LV4=",
-    "https://plugins.jetbrains.com/files/16604/878839/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.15.zip": "sha256-5n8iX6LJ7mm95pUABEXzr7IjZuDdiBvrBY8qYoFaxTU=",
-    "https://plugins.jetbrains.com/files/17718/882517/github-copilot-intellij-1.5.59-243.zip": "sha256-PArPmySjlt/i/GKwm7qZxzjJh9xN2QAKaWTCFMN+yuE=",
+    "https://plugins.jetbrains.com/files/16604/897519/Extra_ToolWindow_Colorful_Icons_Subscription-2025.1.16.zip": "sha256-UvUbaEH7qa7mCvSbj69np3WMu0J+tjiHSrv1hn81lPo=",
+    "https://plugins.jetbrains.com/files/17718/893781/github-copilot-intellij-1.5.61-243.zip": "sha256-VITMmt2NSeGDzVQiu6idk7DcdbmNimhzPs59q3sSWfA=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
     "https://plugins.jetbrains.com/files/18682/864736/Catppuccin_Theme-3.5.2.zip": "sha256-F37RoWSV96ofEw7ckvhSS4nHaXUJOBuWecEhzaH2Zk4=",
     "https://plugins.jetbrains.com/files/18824/887070/CodeGlancePro-2.0.1-signed.zip": "sha256-V92Co+yG64FfOoCZ8EG7MmBbMP80x2EfdJrNcN5VEJM=",
-    "https://plugins.jetbrains.com/files/18922/891154/GerryThemes.jar": "sha256-CZKPa1WrZxEYeU7CipgIpW0F7sTmJKAZ+cJGwJgazqM=",
+    "https://plugins.jetbrains.com/files/18922/904852/GerryThemes.jar": "sha256-5t1unLE4pdG5dW46HWNwp8dxtNVjAYE8EHUKrBs5JO0=",
     "https://plugins.jetbrains.com/files/19275/355572/better_direnv-1.2.2-signed.zip": "sha256-hoFfIid7lClHDiT+ZH3H+tFSvWYb1tSRZH1iif+kWrM=",
     "https://plugins.jetbrains.com/files/20146/811306/Mermaid-0.0.26_IJ.252.zip": "sha256-QTh77pyi4lh7V0DGPFx9kERjFCop219d76wTDwD0SYY=",
     "https://plugins.jetbrains.com/files/21551/323564/ferris-2021.1.zip": "sha256-N66Bh0AwHmg5N9PNguRAGtpJ/dLMWMp3rxjTgz9poFo=",
@@ -2036,71 +2034,64 @@
     "https://plugins.jetbrains.com/files/21667/818221/code-complexity-plugin-1.6.3.zip": "sha256-8agNBVenqaV9DlvRmFP7ul3IZfj9Dij8v/h8QMUb72E=",
     "https://plugins.jetbrains.com/files/21904/744652/intellij-developer-tools-plugin-7.1.0-signed.zip": "sha256-lOPUSxlbgagD0SuXTw+fEdwTxxfUHP1Kl6L+u/oa4fs=",
     "https://plugins.jetbrains.com/files/21962/828479/clouds-docker-gateway-252.25557.34.zip": "sha256-uwonawWIgXi9OXZlQaZl/GDt/iHqsyAKV7ifCgcMqWU=",
-    "https://plugins.jetbrains.com/files/21962/891736/clouds-docker-gateway-253.28294.90.zip": "sha256-fXR4Dyc/OGFXKyQ058KPW5IbdhqIbG5aIB8USrAOSJ4=",
-    "https://plugins.jetbrains.com/files/22407/887323/intellij-rust-252.27397.133.zip": "sha256-szclZHKYcQl8JzswLxMUvUFqY6VtZNmo+eX10W2NiS0=",
-    "https://plugins.jetbrains.com/files/22707/888295/continue-intellij-extension-1.0.52.zip": "sha256-zI+fXMr19+yjxJZRP0HeGGsVBwm96Zo7+1DyxeRtU/0=",
-    "https://plugins.jetbrains.com/files/22857/856960/vcs-gitlab-IU-252.26199.97-IU.zip": "sha256-dJM8j5aLWD6elv46HtXUhPvYWTdAE77m/jwRqztIwDk=",
-    "https://plugins.jetbrains.com/files/22857/871944/vcs-gitlab-IU-252.26830.99-IU.zip": "sha256-bTqJlTkoOyBm370Ks6kFpvxzRJJ7CSucT298YBQtl/M=",
-    "https://plugins.jetbrains.com/files/22857/891754/vcs-gitlab-253.28294.90.zip": "sha256-U6aCeCUS7aq8NqeE1mRT1svmg4PhFMdHvQik+RauN5M=",
+    "https://plugins.jetbrains.com/files/21962/899641/clouds-docker-gateway-253.28294.218.zip": "sha256-qrcvzWEQ9GgnePriIFwdcEDJcCQhz2bjJz1OjomGfkc=",
+    "https://plugins.jetbrains.com/files/22407/901523/intellij-rust-252.28238.28.zip": "sha256-q0RDjC9eIsfusK5Q0Waeu+69ADjU5z8RGDPXhn30diI=",
+    "https://plugins.jetbrains.com/files/22707/896158/continue-intellij-extension-1.0.55.zip": "sha256-4nfUc4ftZB5aQO3gHB+D6HYIyDetqOs9S/W4cdai9ZU=",
+    "https://plugins.jetbrains.com/files/22857/903121/vcs-gitlab-IU-252.28238.33-IU.zip": "sha256-OFwBVKhRgxBlNpvDJU/L5rGzuDClFKEkrhpH7g6mY+4=",
+    "https://plugins.jetbrains.com/files/22857/905872/vcs-gitlab-253.28294.259.zip": "sha256-bHXebtphez+tUlyfYGfDdbGfZiOeTfE+AcRxriJh16o=",
     "https://plugins.jetbrains.com/files/23029/876768/Catppuccin_Icons-1.13.0.zip": "sha256-fE0M8jYTYVIC0bbBDY9fWB+mgGcVIFkeee0VTAMXt2E=",
     "https://plugins.jetbrains.com/files/23043/635877/MermaidChart-1.1.8.zip": "sha256-ssaSY1I6FopLBgVKHUyjBrqzxHLSuI/swtDfQWJ7gxU=",
-    "https://plugins.jetbrains.com/files/23806/867921/Oxocarbon-1.4.7.zip": "sha256-952sONSgui6bSVFYfRhx1PbHWHas24y0SdHl5QhNIdQ=",
-    "https://plugins.jetbrains.com/files/23927/878837/Extra_IDE_Tweaks_Subscription-2025.1.14.zip": "sha256-mAJXZSYib+vH2DPsoLOfV+9wW9fWyUM/nXkwDwqg6FI=",
-    "https://plugins.jetbrains.com/files/24559/878844/Extra_Tools_Pack-2025.1.18.zip": "sha256-sM8SLxkLnIXhkz2xoLV7uJ7oqNMAhliKQwDkSx2GKX4=",
+    "https://plugins.jetbrains.com/files/23806/904375/Oxocarbon-1.4.8.zip": "sha256-9Wg9In1YeoeIg//jJy1GXEeziFPusKPLMZlIHbFioL0=",
+    "https://plugins.jetbrains.com/files/23927/897514/Extra_IDE_Tweaks_Subscription-2025.1.15.zip": "sha256-xH4x7QdOfEJEDDTfioz8oKCRJ1KFk0X2jRhlEiFV5+Y=",
+    "https://plugins.jetbrains.com/files/24559/897580/Extra_Tools_Pack-2025.1.20.zip": "sha256-/7NpzC+WSlbWNvenqp761LFJVMAcxMw3esVct0s2Y+8=",
     "https://plugins.jetbrains.com/files/26084/804883/markdtask-2025.2.zip": "sha256-2Vrm9k4ZqqpWl/EgDrAFNTpUeBhDSYt48JhAWlSWY1A=",
-    "https://plugins.jetbrains.com/files/631/882374/python-252.27397.103.zip": "sha256-v3EO4oMT8CaJJRWikKYKC4TyQ2uyCnP+o5nxLg94+1E=",
+    "https://plugins.jetbrains.com/files/631/896618/python-252.28238.7.zip": "sha256-eCx+P1CiUpSulSQTx9jhGLgOX+6w5AEsE3ZuRNZJrHM=",
     "https://plugins.jetbrains.com/files/6884/711128/handlebars-251.23774.318.zip": "sha256-34s7pOsqMaGoVYhCuAZtylNwplQOtNQJUppepsl4F4Q=",
     "https://plugins.jetbrains.com/files/6884/796395/handlebars-252.23892.201.zip": "sha256-iWKLgk+eWhUmv/lH9+B2HI97d++EYvLwGgtRsJf4aSE=",
-    "https://plugins.jetbrains.com/files/6884/889746/handlebars-253.28294.51.zip": "sha256-2g76+qxNiiV5HYwNH59Jn36fzk6XleVoIjvj9jnTr8Q=",
+    "https://plugins.jetbrains.com/files/6884/899695/handlebars-253.28294.218.zip": "sha256-cBlLj/EjQlntN/tlY+yw+Yp0rxNrQSm8D9+N/gE6+II=",
     "https://plugins.jetbrains.com/files/6954/861041/Kotlin-252.26199.169-IJ.zip": "sha256-Fk/Df5MthwTWnhxv/u8/n2ITMLzZXKogj0tRRyPi5Zw=",
-    "https://plugins.jetbrains.com/files/6954/870901/Kotlin-252.26830.84-IJ.zip": "sha256-C1JXMUNESJ29psA661Z8/R5Jj1155YjVXdgDFcBY01k=",
-    "https://plugins.jetbrains.com/files/6954/882364/Kotlin-252.27397.103-IJ.zip": "sha256-zzSRwttzhbdhyV/De6a1TDSg5746iosG91LBSAeLcUQ=",
-    "https://plugins.jetbrains.com/files/6954/889899/Kotlin-253.28294.51-IJ.zip": "sha256-95kmr+jdrX8ISZrRDXNahdEPVl1Sr4zz8OzZdERCeqw=",
-    "https://plugins.jetbrains.com/files/6981/871946/ini-252.26830.99.zip": "sha256-hETXYiz7bXDOWXjK9tUWST/VzaKdfU4hluuDWF3FTGY=",
-    "https://plugins.jetbrains.com/files/6981/884814/ini-252.27397.129.zip": "sha256-MvKnIEcZhJN/MaEa0okxjf41WKVw7lbBuOJI77rLLoY=",
-    "https://plugins.jetbrains.com/files/6981/889727/ini-253.28294.51.zip": "sha256-LcrnMWhI2K8Png1hnPczaYGdjxZGYiylTP4jXiIECTM=",
+    "https://plugins.jetbrains.com/files/6954/896608/Kotlin-252.28238.7-IJ.zip": "sha256-ou7v0fFwJiRMCNyQkxcRC3M7bDR0EsXQVXB7vwebtIM=",
+    "https://plugins.jetbrains.com/files/6954/902627/Kotlin-253.28294.251-IJ.zip": "sha256-GykUGhGms6mBpjdQ9Ln3eAaX2AyWBIeA0PI3gBPbDG4=",
+    "https://plugins.jetbrains.com/files/6981/897159/ini-252.28238.10.zip": "sha256-29ARoz8vHdMjjbv+yxvbzY2/LLbJ6GWwwMjaNT2P2cI=",
+    "https://plugins.jetbrains.com/files/6981/905873/ini-253.28294.259.zip": "sha256-x8lC/XCddoW3W3etNACfAakEopCkku1Nj5u0G92XQ2Q=",
     "https://plugins.jetbrains.com/files/7086/738977/AceJump.zip": "sha256-BW47ZEUINVnhV0RZ1np7Dkf3lfyrtKoZ9ej/SVct2Xs=",
     "https://plugins.jetbrains.com/files/7125/819837/GrepConsole-13.3.0-IJ2023.3.zip": "sha256-KcRoHqvCcC6qRz58DHkQ6AFqnpyqPhETekuMWBQYYw8=",
     "https://plugins.jetbrains.com/files/7177/711086/fileWatcher-251.23774.318.zip": "sha256-jNHP/vaCaolmvNUQRGmIgSR1ykjDtKqyJ69UIn5cz70=",
     "https://plugins.jetbrains.com/files/7177/796349/fileWatcher-252.23892.201.zip": "sha256-ac4h2uwF6h2L5Cax40t36wTBNFzQn38EVGEL2gts8jQ=",
-    "https://plugins.jetbrains.com/files/7177/889979/fileWatcher-253.28294.51.zip": "sha256-bC0F5tTAp8idkHruKMNABVPYIftIKIniJvBmmLBN7do=",
+    "https://plugins.jetbrains.com/files/7177/899679/fileWatcher-253.28294.218.zip": "sha256-YeY1oe/PKDIHoAnvwDC6rQbzpUk723TyPX11yWnXe90=",
     "https://plugins.jetbrains.com/files/7179/767851/MavenHelper-4.30.0-IJ2022.2.zip": "sha256-Xsw4P/KddgOuwcNBzT3UWkaQBYXLqGop+fQhoL65Dfg=",
-    "https://plugins.jetbrains.com/files/7212/711023/cucumber-java-251.23774.318.zip": "sha256-I7gwjCnW8OXzM5eioM7h6RW9qYaQX0MWJPfHOOL9KJA=",
     "https://plugins.jetbrains.com/files/7212/809131/cucumber-java-252.23892.360.zip": "sha256-ypJOPmcl4881TpMboomVvmspJ3I1sfm5a26l54cfFpo=",
-    "https://plugins.jetbrains.com/files/7212/889840/cucumber-java-253.28294.51.zip": "sha256-TTVywD9dqJ/WA/OS19ga4+WNHcCZIY+eS+Vr9xegCLI=",
+    "https://plugins.jetbrains.com/files/7212/896606/cucumber-java-252.28238.7.zip": "sha256-yudu3+5U30RpvSW3k/1hlosM+p9tpat/DTMz7ZP78/c=",
+    "https://plugins.jetbrains.com/files/7212/902600/cucumber-java-253.28294.251.zip": "sha256-2OA+5HIBQaWDrINu+GpEzZIUQmGO/ShMxQkdjLNWlBI=",
     "https://plugins.jetbrains.com/files/7219/770179/Symfony_Plugin-2025.1.280.zip": "sha256-SgldikXjVx6hUw3LqcN8/NxLLBfnr/LUc/SrIIACl7k=",
     "https://plugins.jetbrains.com/files/7320/855846/PHP_Annotations-12.0.1.zip": "sha256-FQmHb4oo9TgXiJ4b7EEEELagOx31C9iQtsTRoqxCnO4=",
-    "https://plugins.jetbrains.com/files/7322/866568/python-ce-252.26830.24.zip": "sha256-7Tkcnl2km29lxQtBIX0ahKXShy16Lk1EBiwmKZBjpIc=",
-    "https://plugins.jetbrains.com/files/7322/882365/python-ce-252.27397.103.zip": "sha256-RjzA95Pc+UWa1XJklCw2qs6cLL0X8rlMedaxYt5L/G8=",
-    "https://plugins.jetbrains.com/files/7322/889972/python-ce-253.28294.51.zip": "sha256-zhBMPM5oxNtZUa9+gfSiba7iw+5mwrID0a539YhDetE=",
+    "https://plugins.jetbrains.com/files/7322/896612/python-ce-252.28238.7.zip": "sha256-yiKr/0dJWFn4nZoaKEUUsGzFif63DX3j8mpAvujDbGQ=",
+    "https://plugins.jetbrains.com/files/7322/902662/python-ce-253.28294.251.zip": "sha256-Wub+zUyiu9GGjMMZp3J8TaXLvgG5i5UwkI4CNKWRSPc=",
     "https://plugins.jetbrains.com/files/7391/880448/asciidoctor-intellij-plugin-0.44.10.zip": "sha256-k2nL2OupoiqQHkLAauo/bLJ2hQ5HVAXrGEQMkVel0eE=",
     "https://plugins.jetbrains.com/files/7391/880451/asciidoctor-intellij-plugin-0.45.1.zip": "sha256-wXu+Sebzyjc3ZzTFi2yqAyRP5q9tR/f9m+IYVwp9grM=",
     "https://plugins.jetbrains.com/files/7425/760442/WakaTime.jar": "sha256-DobKZKokueqq0z75d2Fo3BD8mWX9+LpGdT9C7Eu2fHc=",
     "https://plugins.jetbrains.com/files/7499/877840/gittoolbox-600.2.0_253-signed.zip": "sha256-FoZIkhtYqEQWOTBKmp3oy2sOPLmPIHF8QjaYAWW8o38=",
     "https://plugins.jetbrains.com/files/7499/883982/gittoolbox-600.1.13_243-signed.zip": "sha256-GJfaRzhKVqXK1boiqUi6TDfPIJ8YymG/vqbY3jau5sI=",
-    "https://plugins.jetbrains.com/files/7724/871939/clouds-docker-impl-252.26830.99.zip": "sha256-abY9ZqQ0z80B2l6HNUJxF3ZyLdLjCYo0K6Y5mlDOZvc=",
-    "https://plugins.jetbrains.com/files/7724/884806/clouds-docker-impl-252.27397.129.zip": "sha256-Ltu7OsDfQD15FTzLNDvwOgqwhctXmQZ6G6IXX7kBtZo=",
-    "https://plugins.jetbrains.com/files/7724/891767/clouds-docker-impl-253.28294.90.zip": "sha256-o+F9+09g8mCv0mfpdED2A4g8VA4C0qHEyJ6tE+Xf6No=",
+    "https://plugins.jetbrains.com/files/7724/903124/clouds-docker-impl-252.28238.33.zip": "sha256-fhilgn6yBEgcUzTnXarAMTZ8n4WIKbtNZKVl/UP6rd4=",
+    "https://plugins.jetbrains.com/files/7724/905864/clouds-docker-impl-253.28294.259.zip": "sha256-if3/c8ouuohfFsl2h1pMaF8K2M32XqXsvfmMaiLw5gM=",
     "https://plugins.jetbrains.com/files/8097/827445/graphql-252.25557.23.zip": "sha256-wN3+7++f6i0MvEmOTiWZgAW1QzM5HiD7jSAMS8jWC5s=",
-    "https://plugins.jetbrains.com/files/8097/889919/graphql-253.28294.51.zip": "sha256-fFNhWfjr8EQR5z056ib1JP0eXxio0ooq/FeiMaQqKgw=",
-    "https://plugins.jetbrains.com/files/8195/871151/toml-252.26830.93.zip": "sha256-trwXodrcUo1SHloOm6hQa3IUBS9F+VxK5jYvOxtSOI8=",
-    "https://plugins.jetbrains.com/files/8195/882551/toml-252.27397.109.zip": "sha256-MVzOzED2tWhoq6p0p2j5f6Gd/TPbIyom4Cu/jdNwekk=",
-    "https://plugins.jetbrains.com/files/8195/891234/toml-253.28294.86.zip": "sha256-CP4BHBg3VWMUBSRRHyYmWLYZBapXzTsX27kWzES2T9M=",
-    "https://plugins.jetbrains.com/files/8327/809293/Minecraft_Development-2025.1-1.8.6.zip": "sha256-mePVZa+63bheH85ylkbX9oOX1Nq/IYLAGHHseOJx520=",
-    "https://plugins.jetbrains.com/files/8327/809294/Minecraft_Development-2025.2-1.8.6.zip": "sha256-NOuzQ+CL+Z8n5gwMBaberLyMvS5KNmXKwZ+j88+SFqU=",
+    "https://plugins.jetbrains.com/files/8097/899668/graphql-253.28294.218.zip": "sha256-DJmS4fPsP2bMtfcl8caAHW5btU8r+loLuVzkLXXyACs=",
+    "https://plugins.jetbrains.com/files/8195/896664/toml-252.28238.9.zip": "sha256-/27gkG8jrj1lIaOkNMopb8G/RB1ecvgU4WJJ1iZbXjU=",
+    "https://plugins.jetbrains.com/files/8195/902852/toml-253.28294.252.zip": "sha256-gRSyTugRf/zD09Kt8QqMrymFOlwEyrhqr5Cb7kEc1x8=",
+    "https://plugins.jetbrains.com/files/8327/900914/Minecraft_Development-2025.1-1.8.10.zip": "sha256-kyBZgi4YBDEDjdF73CEjN/vPMYYd60Ncz1q4HX4uZF8=",
+    "https://plugins.jetbrains.com/files/8327/900915/Minecraft_Development-2025.2-1.8.10.zip": "sha256-8/5P3DVPoj0Df1aIMcE2B7e8ZgV2W14yRvBEa0F8ohg=",
     "https://plugins.jetbrains.com/files/8554/854483/featuresTrainer-252.26199.84.zip": "sha256-euvA9ZNcFcQ6iZ5AC6tpyeJKTkAGzIq4jJ2sdLF0Fno=",
-    "https://plugins.jetbrains.com/files/8554/871926/featuresTrainer-252.26830.95.zip": "sha256-evHs8vwjnUSjN20ewZaMCpKHQbbjOmN+TspNqOMhihM=",
     "https://plugins.jetbrains.com/files/8554/891759/featuresTrainer-253.28294.90.zip": "sha256-3BbZcICo42Qti0t1bBsJOgA6PnXo81iG/u5rINMp3WQ=",
+    "https://plugins.jetbrains.com/files/8554/903134/featuresTrainer-252.28238.33.zip": "sha256-qi4Jszm01TJ/XsksIc9+PGtEwwylXEvsN/rRf5SJLO0=",
     "https://plugins.jetbrains.com/files/8607/786671/NixIDEA-0.4.0.18.zip": "sha256-JShheBoOBiWM9HubMUJvBn4H3DnWykvqPyrmetaCZiM=",
-    "https://plugins.jetbrains.com/files/9164/710996/gherkin-251.23774.318.zip": "sha256-Boy61dRieXmWrnTMfqqYZbdG/DNQ24KdguKN2fcZ+eg=",
     "https://plugins.jetbrains.com/files/9164/827451/gherkin-252.25557.23.zip": "sha256-y66kYTYD+R9Sert2JHWGwFFIgc5UJTssZrjgvzOjljk=",
-    "https://plugins.jetbrains.com/files/9164/889873/gherkin-253.28294.51.zip": "sha256-hLFqui1ivtBn35CZ86faqT9supJuItSxISRvy20wd8w=",
+    "https://plugins.jetbrains.com/files/9164/899634/gherkin-253.28294.218.zip": "sha256-oaiOnF8IO/RrFG3d08kg3lsXp9V1M8c6eAir+XIcIS4=",
     "https://plugins.jetbrains.com/files/9525/711041/dotenv-251.23774.318.zip": "sha256-0c/2qbuu+M6z0gvpme+Mkv23JlQKNTUU+9GL9mh2IFw=",
     "https://plugins.jetbrains.com/files/9525/796325/dotenv-252.23892.201.zip": "sha256-N0DNEtF3FDcRirfjfSCCVUbDIA4SB35F/9XY1tPXXmg=",
-    "https://plugins.jetbrains.com/files/9525/889789/dotenv-253.28294.51.zip": "sha256-GaezfHralpd6MIbjP2ztPZi2WNTiL2GGfETh/HFYKgA=",
+    "https://plugins.jetbrains.com/files/9525/899604/dotenv-253.28294.218.zip": "sha256-rtUeFFyNLu78v07bGvdysE70u0QQaPe75syBLid7Pvw=",
     "https://plugins.jetbrains.com/files/9568/882349/go-plugin-252.27397.103.zip": "sha256-bEDB8GfqxmY1Pqco2mYW55QQvleidHYOdjyj6sWEpKE=",
     "https://plugins.jetbrains.com/files/9707/702581/ANSI_Highlighter_Premium-25.1.5.jar": "sha256-XYCD4kOHDeIKhti0T175xhBHR8uscaFN4c9CNlUaCDs=",
-    "https://plugins.jetbrains.com/files/9707/767822/ANSI_Highlighter_Premium-25.2.1.jar": "sha256-mp1k2BdksxbGH4zUp/7DnjcGi5OXJ7UekCfX6dWZOtU=",
+    "https://plugins.jetbrains.com/files/9707/896146/ANSI_Highlighter_Premium-25.3.0.jar": "sha256-X9aLM7fhdnsDV0A5v5sEHlKQxaCb6YnjvVDe64Lz60o=",
     "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip": "sha256-Mzmmq0RzMKZeKfBSo7FHvzeEtPGIrwqEDLAONQEsR1M=",
     "https://plugins.jetbrains.com/files/9836/840770/intellij-randomness-3.4.2.zip": "sha256-qs+eQbjszqPuwHcsplyMz5JT46RqEAE4sw9qNuupxFU="
   }
