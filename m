From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jetbrains: 2025.2 -> 2025.2.1
Date: Tue, 02 Sep 2025 08:39:11 +0000
Message-ID: <439465.patch.21707ea88b92@nixpkgs.nixlore.dev>
In-Reply-To: <439465@nixpkgs.nixlore.dev>
References: <439465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439465/commits/21707ea88b92a68bd4ada59857b6e41e6dbb03f4
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.2 -> 2025.2.1
jetbrains.gateway: 2025.2 -> 2025.2.1
jetbrains.idea-community: 2025.2 -> 2025.2.1
jetbrains.idea-ultimate: 2025.2 -> 2025.2.1
jetbrains.phpstorm: 2025.2 -> 2025.2.1
jetbrains.pycharm-community: 2025.2.0.1 -> 2025.2.1
jetbrains.pycharm-professional: 2025.2.0.1 -> 2025.2.1
jetbrains.rider: 2025.2 -> 2025.2.0.1
jetbrains.rust-rover: 2025.2 -> 2025.2.1
jetbrains.webstorm: 2025.2 -> 2025.2.1
---
 .../editors/jetbrains/bin/versions.json       | 320 +++++++++---------
 1 file changed, 160 insertions(+), 160 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index ea75e9495906..6f0b593c3cc2 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,10 +11,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "a12d094544f0b5222d34e2cd8b36b1ea834e7c7acdea7b65aae5cb3522ca108e",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.tar.gz",
-      "build_number": "252.23892.426"
+      "version": "2025.2.1",
+      "sha256": "f50e1a1e5172f652efdb7d72dc8c2a6222564671983b0c8b03caa68c56630648",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1.tar.gz",
+      "build_number": "252.25557.127"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -35,10 +35,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "195509b4e35ba3d31f71e3c39ea32e17dbfebddae857691234fc0683802ce448",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.tar.gz",
-      "build_number": "252.23892.437"
+      "version": "2025.2.1",
+      "sha256": "bf96140b50e890215104f0806f5f160161a2889ebf7362a3b936ca0eb304bf67",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1.tar.gz",
+      "build_number": "252.25557.133"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -51,18 +51,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "30e917c55507443c61674d0bdd5cbb40a5b02c628d5073f8a0028ef49e0c50b5",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.tar.gz",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "fc76fe8b6693b18d5d7385bb005f415287dbd5897b313287b9ef56dd0df9d5bd",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1.tar.gz",
+      "build_number": "252.25557.131"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "d28d0d647cf5f0d2eedd49602493be4a3182aec83c73df01b887164f56db0ff4",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.tar.gz",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "ac36d03153894f393fb65c05f57be4722c2a2374d03b7374b37baf856705d5fd",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1.tar.gz",
+      "build_number": "252.25557.131"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,35 +75,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "d0d3e61aaed7c4765b4947a8410a885cf7e1123c488340585ed72151f8c05350",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.tar.gz",
-      "build_number": "252.23892.419",
+      "version": "2025.2.1",
+      "sha256": "0cc9235210dc09fb54602f176de881c4f2b6852d7a5f2ae9f7750d83a3ffa8f6",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1.tar.gz",
+      "build_number": "252.25557.128",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "2b95c6169c6f9bb00657e24cecdad23281c423b661918c09781894f3508f8672",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1.tar.gz",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "fda3fef97cbc6591cee64fdc7e48bb7a5634be63e527293cd5146537dc562493",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.tar.gz",
+      "build_number": "252.25557.130"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "555a20eb9a695f52430fc3ef1b43c229186df5bf1c8962de55db0ef7eb308fb4",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1.tar.gz",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "2d62753a2c77dcc268593c28fb965bed6e6e6e89f9739c54e21b01024f91a2c0",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.tar.gz",
+      "build_number": "252.25557.130"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "661d5e8fc12e6373e7a84ee197aa755d77c2e3fe0246284c79bc20682d39d309",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.tar.gz",
-      "build_number": "252.23892.524"
+      "version": "2025.2.0.1",
+      "sha256": "6564e426e74e760409c39c475cbb3d2d39265574346e1387b7f359d3fcad85fd",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1.tar.gz",
+      "build_number": "252.23892.537"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -116,18 +116,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "98bf8781c9325d3c4ddd6b0f4efb934b209f2afcbf97533effd2e8ffe40800e0",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.tar.gz",
-      "build_number": "252.23892.452"
+      "version": "2025.2.1",
+      "sha256": "19fde47a5c3c8e1b21b402c3351018eed64e2cff575f32a86c884168b522074a",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1.tar.gz",
+      "build_number": "252.25557.134"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.2",
-      "sha256": "85c83e8ed716e9cda03be922fd10d95c482f9f3c27e095dd768ddefd1e69462f",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.tar.gz",
-      "build_number": "252.23892.411"
+      "version": "2025.2.1",
+      "sha256": "8d03ae22e4bac309edbf58310b4fc758fedaee5dc065467eeda005fac5217d2b",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1.tar.gz",
+      "build_number": "252.25557.126"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,10 +150,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "a594949bd15a70dd17906d056778b8107a209e0bc874a188b411da8e8f7e4f16",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.426"
+      "version": "2025.2.1",
+      "sha256": "7fff28163607d3a6da7eceb788829cb81ac03e90f694d7b2c0a47b2821b47f4a",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.127"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -174,10 +174,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "f0149112bf8813cd37cdf65fa098b2261914263854b025001cfffd0592fc2e69",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.437"
+      "version": "2025.2.1",
+      "sha256": "8c4a8c0d15f5afbb17f0ea54e4455f4d69407536459d0d4986fce966e8ae9290",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.133"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -190,18 +190,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "dead5589e78a10e5b6df76c484139679c80c94d1ce9c9c5778721ced1ee02b5d",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "ca454bcfe40196adacf12c726d8d44876d8a03c88884f7a08715e5562a45d1a2",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.131"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "eb6b322db2679b45d9d362fc4579b5ddbd1b7510b9f407ea8c34d18b90f62e7b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "bf292cf0a2822c4b697e4d1e6a7c049c6b91f8cab3d457259d52fd65bbdcdea9",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.131"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,35 +214,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "06821ba75ce5dd5f192246befd5aedfc236606d8c4a1a2c15bf3d21a39c6cf04",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.419",
+      "version": "2025.2.1",
+      "sha256": "68f4d7f3ca81e25023a08a34d1163fdcf0ef8f803cbdd9bc81efdcadd2ccf7ae",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.128",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "820f8f1a749d2544a4e4511ff23e8b55f3fe5faa4e0b715ba44999f784c5ac94",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1-aarch64.tar.gz",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "6d078405b94e984a4306c81c1ce73a8e95b3bcead176ee8f830ee9928d8e5df5",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.130"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.2.0.1",
-      "sha256": "d5a00d4774ad5861fad457494b644bb0ee4c6017f1f6c881da4afd23b44fdaf7",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1-aarch64.tar.gz",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "39400c3134a74ae653df31e9dae3b464d9bb6970110e9028e81d22175c40f407",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.130"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "19b8c6322aac489888afe9eea81dcb6a114b4cc75d525ee3ea8a86899c6b42c7",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.524"
+      "version": "2025.2.0.1",
+      "sha256": "a6dcbd1e824cdd8aeb537ea40325350e997f6768305eb65b6d8be138954f32b8",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1-aarch64.tar.gz",
+      "build_number": "252.23892.537"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -255,18 +255,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "aeb1876b94904056994b8735c4e9b35b2579daea843347ae04eaf9634bb71370",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.452"
+      "version": "2025.2.1",
+      "sha256": "60d22c93e3924f3defa51ace317fc6f715a6a5ef4e8ec18f1f361e6aa1d2a9d5",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.134"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2",
-      "sha256": "e7d22b83e0ca89d9aa7663c5444382d77296e7b71ec3e73133f85e83363c0a45",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2-aarch64.tar.gz",
-      "build_number": "252.23892.411"
+      "version": "2025.2.1",
+      "sha256": "ce335848f4771392c971d054b4a378a98ee6f77347c1e64d0631981715a034e3",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1-aarch64.tar.gz",
+      "build_number": "252.25557.126"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,10 +289,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "7fb1e9149b29e9794af5975715f14c65b856358ea64161eddb81a80e576158cf",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.dmg",
-      "build_number": "252.23892.426"
+      "version": "2025.2.1",
+      "sha256": "1cc896ae584c51009674f12d9c43d481b108b8e59243e60b094e7a967bb64652",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1.dmg",
+      "build_number": "252.25557.127"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -313,10 +313,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "637f096b34e8fb4425c570c3140de464ee96884b222cec5df1f630ea7aed833f",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.dmg",
-      "build_number": "252.23892.437"
+      "version": "2025.2.1",
+      "sha256": "4f48557a9a1ded6a88bc6bf17d65879f54b2314142c65e65d844df92d770de03",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1.dmg",
+      "build_number": "252.25557.133"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -329,18 +329,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "ded2e2b6ade9040a8a32a690c34e1c1c90daa35ec6c3956217cf780c38380445",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.dmg",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "48d3f6523cc6fe94ad8020357b6de5e977fb2a49c8041773ffae7f946d418224",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1.dmg",
+      "build_number": "252.25557.131"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "a142bd47516ee184d3d76676d78451f3e9e05a32ba8fdf8778ac04579b3accab",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.dmg",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "a768de8ff17cfb940d402ed907777e50c669e770ccd7515613086cd6d35f81d4",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1.dmg",
+      "build_number": "252.25557.131"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,35 +353,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "2a28e39d10e6470c25839698a160eb0076fb5f8a1e0e3cb9000876d05ab0d502",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.dmg",
-      "build_number": "252.23892.419",
+      "version": "2025.2.1",
+      "sha256": "8ea7143923c6f18c130e8d85530c423fa4eea5a81543094af9ad4c8155a26215",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1.dmg",
+      "build_number": "252.25557.128",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "0fa4e9c93bcb1f0d56dd7faecbb01b38d3c07fbbcf4fc8c0ad4dc5dc2f15b5a9",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1.dmg",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "34399746d564baf5c15a7e4be8e37c4146de7e27efe965afba1344d3aaceae2a",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1.dmg",
+      "build_number": "252.25557.130"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "440e613cc7e9d02ea27c921168b27a120e0eed5d084d878a6e7f9af3c874ac1a",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1.dmg",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "52b9c5b8b6fc8cf6a460e5a57c231f052c690e0b5a10f566ab9f380460daff4f",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1.dmg",
+      "build_number": "252.25557.130"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "c03da6f4c519e1c697ada502f43d1152e41614262970cbbf4df15d2f470658f3",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.dmg",
-      "build_number": "252.23892.524"
+      "version": "2025.2.0.1",
+      "sha256": "88e356f3d6c862c77368a9c034f3a895560f468b79f45af87daa410b5737f451",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1.dmg",
+      "build_number": "252.23892.537"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -394,18 +394,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "c0f19ea5e9c7cb27f80312d0eb8c7f7c3b294a0bf583b0a423930827f3cd73c5",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.dmg",
-      "build_number": "252.23892.452"
+      "version": "2025.2.1",
+      "sha256": "9143fa9bfcab98ed2a5215c006bb6bf5521ee5c9a9f08f6f321d0a873cfb39cc",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1.dmg",
+      "build_number": "252.25557.134"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.2",
-      "sha256": "c748bf829295f1d431c032ccbe88d3bcaf771699c8e654ea4bc9f419fb87b576",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.dmg",
-      "build_number": "252.23892.411"
+      "version": "2025.2.1",
+      "sha256": "38ba2b01c688d838f5cb533eb9d575223135eb753d7f38865aaf4d27b56b5bf5",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1.dmg",
+      "build_number": "252.25557.126"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,10 +428,10 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "40be28243da1bdb90308e997656af5872103a32d167e1539dd4e1b00a7ce0ea4",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2-aarch64.dmg",
-      "build_number": "252.23892.426"
+      "version": "2025.2.1",
+      "sha256": "d8256fee77311192ffcb45d9efa5fa57fb2ea83a22925f49bc5880106f7b9ee4",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.127"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
@@ -452,10 +452,10 @@
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "d8be067bdd845c3c61e8e9c214b1591c2658e0a59ba5e0a45f3b1129f9c6fa63",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2-aarch64.dmg",
-      "build_number": "252.23892.437"
+      "version": "2025.2.1",
+      "sha256": "94bb0fb41eaaea744173fe321b7e17cac898088eb7738c68b8d271ca437dee80",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.133"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
@@ -468,18 +468,18 @@
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIC-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "a77e9808be00c2225504cd4710fca625027e46ab3d131b3cdfceb982286f4d94",
-      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2-aarch64.dmg",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "dcafd8e623819b0696044d23874423f905224462844155a3c282fd4f62a7d578",
+      "url": "https://download.jetbrains.com/idea/ideaIC-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.131"
     },
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "1055a85e2524a67cafa0aa51e75a6d7adf14e7e05a5e52d833a60de5112b60d7",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2-aarch64.dmg",
-      "build_number": "252.23892.409"
+      "version": "2025.2.1",
+      "sha256": "96523081d1d686425b166698870a4467600724faac060a938a05838b0b9f8a9c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.131"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,35 +492,35 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "d4ca651a534dfa72d6c6221c23a49bb4bf10a533013db71d51096bb380f1a9c0",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2-aarch64.dmg",
-      "build_number": "252.23892.419",
+      "version": "2025.2.1",
+      "sha256": "9da242618b2f540d8fc34937743e2ebcd71af6341420474b0bf9285464a81a68",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.128",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-community-{version}-aarch64.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "acdbfd143a7da358cbd9b1410eff8763f9650c58f9a976d80a9aa8977f358e00",
-      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.0.1-aarch64.dmg",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "01a969ec274754d93e4a85b5033cd1ebc368ce3a2d664753744ebfd6d8e1d8cf",
+      "url": "https://download.jetbrains.com/python/pycharm-community-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.130"
     },
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.2.0.1",
-      "sha256": "9d3265dd828c45681ba608ee2325b3b560396b7048290d7c69714cbc99e86fd7",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.0.1-aarch64.dmg",
-      "build_number": "252.23892.515"
+      "version": "2025.2.1",
+      "sha256": "eeb571d345eb52af2ed92e7217aa5b9469e5d9074b7a98c23a227bedf54ab834",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.130"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "ec385a005fb740e6b12a5232ae57c7d189b3d32ac4813734b04d4257421368a3",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2-aarch64.dmg",
-      "build_number": "252.23892.524"
+      "version": "2025.2.0.1",
+      "sha256": "4c618255221b8569f04fd6e4ad6050ba2288d2aba13f5f10a12063638ef166ee",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.2.0.1-aarch64.dmg",
+      "build_number": "252.23892.537"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
@@ -533,18 +533,18 @@
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "dd0681951c4a8f2a4b97480f37f29c688ff8c7572d96d2417c4bdac1988d17f6",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2-aarch64.dmg",
-      "build_number": "252.23892.452"
+      "version": "2025.2.1",
+      "sha256": "469b4b7c42aa808a5f9d94315f4cc412ad74ef76ff51654d441ef16c5063dc27",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.134"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.2",
-      "sha256": "5f29ca9472c068f8086cb05c4ef3b0fb2b88d4888ef1c5430a0e1f2c771ccbce",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2-aarch64.dmg",
-      "build_number": "252.23892.411"
+      "version": "2025.2.1",
+      "sha256": "dd3220a9458cd1574a96a75922e5439689f494516af9f5e76c5b74ffb37ec488",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.1-aarch64.dmg",
+      "build_number": "252.25557.126"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
