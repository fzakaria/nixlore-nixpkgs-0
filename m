From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] [mobile] qml: use generic names for id fields
Date: Sun, 03 Aug 2025 13:21:51 +0000
Message-ID: <430636.patch.8a107c6e3b1d@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/8a107c6e3b1d65b80e7477e41469e04212ad16c4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename "enableButton" to "firstButton" and "welcomeText" to "mainText".
---
 .../src/modules/mobile/fde_confirm.qml                    | 8 ++++----
 .../src/modules/mobile/install_confirm.qml                | 6 +++---
 .../src/modules/mobile/ssh_confirm.qml                    | 8 ++++----
 .../src/modules/mobile/welcome.qml                        | 4 ++--
 4 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
index a7efc82d91ca..3349128727dd 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/fde_confirm.qml
@@ -19,7 +19,7 @@ Item {
     height: parent.height
 
     Text {
-        id: welcomeText
+        id: mainText
         anchors.horizontalCenter: parent.horizontalCenter
         anchors.top: parent.top
         anchors.topMargin: 30
@@ -37,9 +37,9 @@ Item {
     }
 
     Button {
-        id: enableButton
+        id: firstButton
         anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: welcomeText.bottom
+        anchors.top: mainText.bottom
         anchors.topMargin: 40
         width: 500
 
@@ -52,7 +52,7 @@ Item {
 
     Button {
         anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: enableButton.bottom
+        anchors.top: firstButton.bottom
         anchors.topMargin: 40
         width: 500
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml
index 5872382adb7f..1a0f46ad4f89 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/install_confirm.qml
@@ -19,7 +19,7 @@ Item {
     height: parent.height
 
     Text {
-        id: welcomeText
+        id: mainText
         anchors.horizontalCenter: parent.horizontalCenter
         anchors.top: parent.top
         anchors.topMargin: 30
@@ -34,9 +34,9 @@ Item {
     }
 
     Button {
-        id: enableButton
+        id: firstButton
         anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: welcomeText.bottom
+        anchors.top: mainText.bottom
         anchors.topMargin: 40
         width: 500
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
index f35fbccfe239..24c347883098 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/ssh_confirm.qml
@@ -19,7 +19,7 @@ Item {
     height: parent.height
 
     Text {
-        id: welcomeText
+        id: mainText
         anchors.horizontalCenter: parent.horizontalCenter
         anchors.top: parent.top
         anchors.topMargin: 30
@@ -40,9 +40,9 @@ Item {
     }
 
     Button {
-        id: enableButton
+        id: firstButton
         anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: welcomeText.bottom
+        anchors.top: mainText.bottom
         anchors.topMargin: 40
         width: 500
 
@@ -55,7 +55,7 @@ Item {
 
     Button {
         anchors.horizontalCenter: parent.horizontalCenter
-        anchors.top: enableButton.bottom
+        anchors.top: firstButton.bottom
         anchors.topMargin: 40
         width: 500
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
index 6f0fbbe000e3..7f1c1db97876 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/welcome.qml
@@ -34,7 +34,7 @@ Page
                 source: "file:///usr/share/calamares/branding/default-mobile/logo.png"
             }
             Text {
-                id: welcomeText
+                id: mainText
                 anchors.horizontalCenter: parent.horizontalCenter
                 anchors.top: logo.bottom
                 anchors.topMargin: 50
@@ -53,7 +53,7 @@ Page
 
             Button {
                 anchors.horizontalCenter: parent.horizontalCenter
-                anchors.top: welcomeText.bottom
+                anchors.top: mainText.bottom
                 anchors.topMargin: 50
                 width: 500
 
