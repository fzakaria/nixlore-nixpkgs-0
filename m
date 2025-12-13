From: "Boris Dudelsack" <bdudelsack@progeek.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jetbrains: 2024.0 -> 2025.3.0.4
Date: Sat, 13 Dec 2025 17:21:46 +0000
Message-ID: <470498.patch.5439a3b822fd@nixpkgs.nixlore.dev>
In-Reply-To: <470498@nixpkgs.nixlore.dev>
References: <470498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470498/commits/5439a3b822fdac39744c02ad3631aa263a267ec1
X-GitHub-Login: bdudelsack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jetbrains.clion: 2025.2.4 -> 2025.3
jetbrains.datagrip: 2025.2.4 -> 2025.3
jetbrains.dataspell: 2025.2.3 -> 2025.3
jetbrains.gateway: 2025.2.4 -> 2025.3
jetbrains.goland: 2025.2.4 -> 2025.3
jetbrains.idea-ultimate: 2025.2.4 -> 2025.3
jetbrains.idea: 2024.0 -> 2025.3
jetbrains.phpstorm: 2025.2.4 -> 2025.3
jetbrains.pycharm-professional: 2025.2.4 -> 2025.3
jetbrains.rider: 2025.3 -> 2025.3.0.4
jetbrains.ruby-mine: 2025.2.4 -> 2025.3
jetbrains.rust-rover: 2025.2.4.1 -> 2025.3
jetbrains.webstorm: 2025.2.4 -> 2025.3
---
 .../editors/jetbrains/bin/versions.json       | 416 ++++++++++--------
 1 file changed, 224 insertions(+), 192 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 9ca13d10319f..451e3ac54e87 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -11,42 +11,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "72c89e91f6636aa53930288fe02466e5e09a50a3c8b6ed5ad2f69b35ec9bacc5",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.4.tar.gz",
-      "build_number": "252.27397.114"
+      "version": "2025.3",
+      "sha256": "b9daed1c33f2e4a93bf503e227cda5a9fbaa3129e064bb97d7c2bd1304a4a2a7",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.tar.gz",
+      "build_number": "253.28294.335"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "37d0af4ec30b94c71d3507fe35b3b0bdd389903db7e2f1a8ed73353b22718476",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4.tar.gz",
-      "build_number": "252.26830.46"
+      "version": "2025.3",
+      "sha256": "010ad3a676cfe984e7498d1eb4f84686d7a110acbde4f9d288f53967255340e6",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.tar.gz",
+      "build_number": "253.28294.259"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.tar.gz",
-      "version": "2025.2.3",
-      "sha256": "1e4bc499da1ce8c63e8a4526159c20ef8a797315dc6d3ab4c8eb109f323faba6",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3.tar.gz",
-      "build_number": "252.27397.129"
+      "version": "2025.3",
+      "sha256": "40886bb4e31f20dd2e9efa4b724dd67dac647ac3337f2a2b98285097fe55d8a3",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3.tar.gz",
+      "build_number": "253.28294.351"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "8fcf16255ff0bdc2b25132abd6c7a30d577c73bf6106c17a96320b6a1abac4b2",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.4.tar.gz",
-      "build_number": "252.27397.101"
+      "version": "2025.3",
+      "sha256": "90c8a54f619245a5435c343f94f39595ab59cd3cbada569e2b1e28bcacdbcb4a",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.tar.gz",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "fb42978d55271e6fa3165b1d010b3e0bacb8cd5c4f4073712332c62f32d2ebab",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.4.tar.gz",
-      "build_number": "252.27397.100"
+      "version": "2025.3",
+      "sha256": "6151856286ea546eb8af9aeb025772cee6bd57134f45494a818e8da20a8691c6",
+      "url": "https://download.jetbrains.com/go/goland-2025.3.tar.gz",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -59,10 +59,18 @@
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "4d909f989d7fa0a002f5bc669e002e8ab336ee7091f32756a74549cd8c11f432",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.4.tar.gz",
-      "build_number": "252.27397.103"
+      "version": "2025.3",
+      "sha256": "13f4174ba16c1cef04871cb261433536d002586c269a809392c20ee3f94959f5",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.tar.gz",
+      "build_number": "253.28294.334"
+    },
+    "idea": {
+      "update-channel": "IntelliJ IDEA RELEASE",
+      "url-template": "https://download-cdn.jetbrains.com/idea/idea-{version}.tar.gz",
+      "version": "2025.3",
+      "url": "https://download-cdn.jetbrains.com/idea/idea-2025.3.tar.gz",
+      "build_number": "253.28294.334",
+      "sha256": "13f4174ba16c1cef04871cb261433536d002586c269a809392c20ee3f94959f5"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -75,10 +83,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "ad2413006344762fb46dc47246e983053b08f763df5c0a2ba0f70ede79a76c3d",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.4.tar.gz",
-      "build_number": "252.27397.112",
+      "version": "2025.3",
+      "sha256": "eba685d65ac062f157288c7c70839647c482163df90e85930f217a0836927dd2",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.tar.gz",
+      "build_number": "253.28294.345",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -92,42 +100,42 @@
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "f1613a171ab07ba0e7ccd13cb537af4da8920c89cf4a13c64a3f7ae72e803701",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.4.tar.gz",
-      "build_number": "252.27397.106"
+      "version": "2025.3",
+      "sha256": "a410c9c5834ede16373325ea21b850e309557db5d9dcca3674caf92ea7c5bf05",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.3.tar.gz",
+      "build_number": "253.28294.336"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.tar.gz",
-      "version": "2025.3",
-      "sha256": "bf7be76634ec70dc33008505a08dcc024d4d7ec2bf0e4ace8a71f219d2f40706",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.tar.gz",
-      "build_number": "253.28294.88"
+      "version": "2025.3.0.4",
+      "sha256": "ff9a6064aef78ab35f6c1e3544d70d6ab38b6f9af919fdeae9be98942dae8f8f",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.4.tar.gz",
+      "build_number": "253.28294.356"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "9249ee0e99e24b3898065c5328f56814fb1a8b53afc192e81e7b70e0982eb116",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.4.tar.gz",
-      "build_number": "252.27397.109"
+      "version": "2025.3",
+      "sha256": "05c2164665df4d81088243328193fb43c09b98f761d221e5f2da7666ac8b5243",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.tar.gz",
+      "build_number": "253.28294.331"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.tar.gz",
-      "version": "2025.2.4.1",
-      "sha256": "a51a62af4801f7f4caf8586dde0354d06f6bc351660b75feff554e756874cb37",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.4.1.tar.gz",
-      "build_number": "252.27397.133"
+      "version": "2025.3",
+      "sha256": "cf4fdda1de96797780f56cf3d340fe107077f33695a25a850c8c7f26f28f6ef7",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.tar.gz",
+      "build_number": "253.28294.352"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "218d0cb6acd1f63c9b2877738af808279796d3d7e13318b54b021c8526d49b86",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.4.tar.gz",
-      "build_number": "252.27397.92"
+      "version": "2025.3",
+      "sha256": "c95584e810059c15d8e42f6e0aa09a9c19fa7386bdc2fe50dd6ff27d4274d7ef",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.tar.gz",
+      "build_number": "253.28294.332"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -150,42 +158,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "b89010db5272eb6490a0084bd3247c9de657ffd0d12a827147f2c77a406f85b5",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.114"
+      "version": "2025.3",
+      "sha256": "fa9235595791ae062fae9662287d570f9700e9a749f625273f837c43a33c8cdd",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.335"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "7df40778500a599d565ba985d1583f3334903fbb731f53add526b19557208d97",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.26830.46"
+      "version": "2025.3",
+      "sha256": "52a2e70f8903ee70ceb7fd45216f5d3ac35718ba066b30cb084c6bcacf9a5098",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.259"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.tar.gz",
-      "version": "2025.2.3",
-      "sha256": "4bebb406617b4179791d4b6560dc50355760773ef37f6ce9f27bd0d1fd638750",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3-aarch64.tar.gz",
-      "build_number": "252.27397.129"
+      "version": "2025.3",
+      "sha256": "48967c964c0230c927e5ec911c51fa27d651e1a7a74f1e276b85a09101cc9840",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.351"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "feecd98be28ce72ebdbc0d7d31d2c0bbc1fa968dc5f0fc093804398839ee4826",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.101"
+      "version": "2025.3",
+      "sha256": "204ed3f7262877d0a46aaf30c5bafb7216b4e9736bebee71425c993c18486af8",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "09e5790b20c5ca952af8c86a6094e83aa250d9eb751d144800ba83701d3512a8",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.100"
+      "version": "2025.3",
+      "sha256": "c530dd4bcc7a075a040b64859ecb34142c8fc0399625c5a13ae2d7a8f5974340",
+      "url": "https://download.jetbrains.com/go/goland-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -198,10 +206,18 @@
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "f5687e1d0dc416d6f0fb89495d2b4ad4639d4896497db245272d1fe697b1037b",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.103"
+      "version": "2025.3",
+      "sha256": "07c83a9d219fa8945b6accb7f3284658553e5c812053a97621b8f84bc031e57c",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.334"
+    },
+    "idea": {
+      "update-channel": "IntelliJ IDEA RELEASE",
+      "url-template": "https://download-cdn.jetbrains.com/idea/idea-{version}-aarch64.tar.gz",
+      "version": "2025.3",
+      "url": "https://download-cdn.jetbrains.com/idea/idea-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.334",
+      "sha256": "07c83a9d219fa8945b6accb7f3284658553e5c812053a97621b8f84bc031e57c"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -214,10 +230,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "60638fee7ed81f75bae931b96d540aa80e8753709f138b60a766a6e29771a3da",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.112",
+      "version": "2025.3",
+      "sha256": "703707490cdc0a547a4045bb2077ff372ce4d3a8928a90918d4bfc8e40d9eb4d",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.345",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -231,42 +247,42 @@
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "91569e7ba9988af1aa4d9973f52dfa8af8a94f32a53faa8457c7ba17d25f43b3",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.106"
+      "version": "2025.3",
+      "sha256": "97f00b722caba564eaf4eda35bb3344a92f3bd76e798ea58e65f45efa4054e14",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.336"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.tar.gz",
-      "version": "2025.3",
-      "sha256": "bce1eed1a6fac3cc0850fc2b38ef557e1c51872c4b619a86ce36d002f6cbcbcb",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3-aarch64.tar.gz",
-      "build_number": "253.28294.88"
+      "version": "2025.3.0.4",
+      "sha256": "dadb847fc78aaca3542b450770baf7e2030ba61198134c45dfc46a08e6db6b66",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.4-aarch64.tar.gz",
+      "build_number": "253.28294.356"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "4071efa011638cf96f50962b4a7cdf1a28bbdc58af0ebc4c96ddfcc44de48621",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.109"
+      "version": "2025.3",
+      "sha256": "fe1095a78c3d1519fb102428639e8ecc1fa3eb15d462f662d265ce30e16b1011",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.331"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.tar.gz",
-      "version": "2025.2.4.1",
-      "sha256": "83d868b92b79907dc42d9e4aacc2a2aae3f9838d392c5a7593487bf4cbb8c641",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.4.1-aarch64.tar.gz",
-      "build_number": "252.27397.133"
+      "version": "2025.3",
+      "sha256": "e45163ee3b5d86251b27c43a56a2345ec870dbedde62f7d5d467249ff378575b",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.352"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.tar.gz",
-      "version": "2025.2.4",
-      "sha256": "1a424cb2a6c82b4fd23e087264a91dfce3a8e78d49c8988f461deafa1aa73d37",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.4-aarch64.tar.gz",
-      "build_number": "252.27397.92"
+      "version": "2025.3",
+      "sha256": "5e0646f0a37e4dad896c35dc374f10fa24e9c9f665deacb52efc7a40462c0001",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3-aarch64.tar.gz",
+      "build_number": "253.28294.332"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -289,42 +305,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "04383caba9ba670841dd336e546f2027b28286d23ea30298e66f422fbc081272",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.4.dmg",
-      "build_number": "252.27397.114"
+      "version": "2025.3",
+      "sha256": "339522dc5e30c15c6437327308d1f673996406fd1898bf1740052fb146703063",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3.dmg",
+      "build_number": "253.28294.335"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "9267cd82c2589f6f2f52f71960a8ba201bd9f02b8c10dede99323b845360de7b",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4.dmg",
-      "build_number": "252.26830.46"
+      "version": "2025.3",
+      "sha256": "4a92e083ddc6edb7ff1639705d6bd3cf8d47d960659a9aa71e19b95fafad8d07",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3.dmg",
+      "build_number": "253.28294.259"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}.dmg",
-      "version": "2025.2.3",
-      "sha256": "7d1a60c4367a1e1bd43aec494177c4c30744cb5bf904a3c71d2a3d13439a7b12",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3.dmg",
-      "build_number": "252.27397.129"
+      "version": "2025.3",
+      "sha256": "3d4ec6116a618d0354fed1ff7ee6aba3547c5e1c9e916a60f9e9aa37ea82ea56",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3.dmg",
+      "build_number": "253.28294.351"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "1d308fc4f4a1649cd51834babe17028ff763347fd461f43d2f9fffeb0ac6d47d",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.4.dmg",
-      "build_number": "252.27397.101"
+      "version": "2025.3",
+      "sha256": "282fd7f302d95adeed022f8d6c679d3292778f96205394af52dd090f6201f338",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3.dmg",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "0a54191caca25c4ef4f82a2fd44bbd90b44a59054034aa586e5c53d6fe7257b6",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.4.dmg",
-      "build_number": "252.27397.100"
+      "version": "2025.3",
+      "sha256": "e1df4f10b158c7788736559666244e994500a40db5b08661e2691357d269dbf4",
+      "url": "https://download.jetbrains.com/go/goland-2025.3.dmg",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -337,10 +353,18 @@
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "045f0d832c9d9d3360dfaf82aece11c125b6ba1c879c86bc19568f3ee77e24e6",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.4.dmg",
-      "build_number": "252.27397.103"
+      "version": "2025.3",
+      "sha256": "00750ae1c1b90f8df8116bfcfdf498aec9ed0b19036d0eda025a3a9b89cb5d79",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3.dmg",
+      "build_number": "253.28294.334"
+    },
+    "idea": {
+      "update-channel": "IntelliJ IDEA RELEASE",
+      "url-template": "https://download-cdn.jetbrains.com/idea/idea-{version}.dmg",
+      "version": "2025.3",
+      "url": "https://download-cdn.jetbrains.com/idea/idea-2025.3.dmg",
+      "build_number": "253.28294.334",
+      "sha256": "00750ae1c1b90f8df8116bfcfdf498aec9ed0b19036d0eda025a3a9b89cb5d79"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -353,10 +377,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "ad55cc42a605da0495cfb965e4d13e0de6ab29f04b50d97457dab724628c96bb",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.4.dmg",
-      "build_number": "252.27397.112",
+      "version": "2025.3",
+      "sha256": "bc2194289d3d91fd377b2868ff1093d8a5e68c434c81bb10ec83b999cdc906f4",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3.dmg",
+      "build_number": "253.28294.345",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -370,42 +394,42 @@
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "26a7bbaf2fb5d101bfa68ba085913a598c8898594f265044f56fd2c9ac051c06",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.4.dmg",
-      "build_number": "252.27397.106"
+      "version": "2025.3",
+      "sha256": "e40a427311880bda6cf805c85426216bf45a6c1a6e7e91e3a5254c0baf4f68c7",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.3.dmg",
+      "build_number": "253.28294.336"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}.dmg",
-      "version": "2025.3",
-      "sha256": "add7e6e67b9f2588979782d86a7ff680a263ef41cd13664ed703975a6498976e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.dmg",
-      "build_number": "253.28294.88"
+      "version": "2025.3.0.4",
+      "sha256": "3acf63c96a464e2ae60a50618f9ebb178ffb30cdb71657796296bc1726710fa0",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.4.dmg",
+      "build_number": "253.28294.356"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "2f418dbf559fcab77f4df7c602b8c6de996e4360bfa69feae7f1f0a9d1ecc1bf",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.4.dmg",
-      "build_number": "252.27397.109"
+      "version": "2025.3",
+      "sha256": "a6972341e7402260f03bead993b78c7e77f00409f45907e5868b6a45c62581cc",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3.dmg",
+      "build_number": "253.28294.331"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}.dmg",
-      "version": "2025.2.4.1",
-      "sha256": "ec6faaaf119306c8b102b63492a530d8a1cf62f63c6f082543408c5c94e704bf",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.4.1.dmg",
-      "build_number": "252.27397.133"
+      "version": "2025.3",
+      "sha256": "22d893b56bfc2ccbb9c556a77cc46db99a7bc48529ea73b5fc71ef901c6cadec",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3.dmg",
+      "build_number": "253.28294.352"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}.dmg",
-      "version": "2025.2.4",
-      "sha256": "dadcde8679597d7bb9d11518207b36a0b44a76407b84bbe7ebedba54db7bd8de",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.4.dmg",
-      "build_number": "252.27397.92"
+      "version": "2025.3",
+      "sha256": "48cb8d6ad7e4dc39fd9e75edc6b767fd77e2fb73d6004edc2c10152b564b05b6",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3.dmg",
+      "build_number": "253.28294.332"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
@@ -428,42 +452,42 @@
     "clion": {
       "update-channel": "CLion RELEASE",
       "url-template": "https://download.jetbrains.com/cpp/CLion-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "7bdef6d73e0edfbc5ef02b7e74e5508e5b18a9c21afb5ba82488527d837e2a94",
-      "url": "https://download.jetbrains.com/cpp/CLion-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.114"
+      "version": "2025.3",
+      "sha256": "3400aa49c6ded593d66ef9e6af1d543c0450ea482f6ffa0a7dd9a7306d9f0920",
+      "url": "https://download.jetbrains.com/cpp/CLion-2025.3-aarch64.dmg",
+      "build_number": "253.28294.335"
     },
     "datagrip": {
       "update-channel": "DataGrip RELEASE",
       "url-template": "https://download.jetbrains.com/datagrip/datagrip-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "13d41b91c0194078afed78974f5023a793822c46609e6273dfacd831bebecc83",
-      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.2.4-aarch64.dmg",
-      "build_number": "252.26830.46"
+      "version": "2025.3",
+      "sha256": "16a5df01852648a82082fb667bbed6fcb43e15ef9a91e35a0be422dd37d07180",
+      "url": "https://download.jetbrains.com/datagrip/datagrip-2025.3-aarch64.dmg",
+      "build_number": "253.28294.259"
     },
     "dataspell": {
       "update-channel": "DataSpell RELEASE",
       "url-template": "https://download.jetbrains.com/python/dataspell-{version}-aarch64.dmg",
-      "version": "2025.2.3",
-      "sha256": "ad8a2d8403c7d44f66d0905ab6d28a3e888e78b9cc140725e7ca744257c6ce58",
-      "url": "https://download.jetbrains.com/python/dataspell-2025.2.3-aarch64.dmg",
-      "build_number": "252.27397.129"
+      "version": "2025.3",
+      "sha256": "3d03ff4663b0fb0655df288a6dddf2cd0df85dd27a2ad821db10754eba8b919e",
+      "url": "https://download.jetbrains.com/python/dataspell-2025.3-aarch64.dmg",
+      "build_number": "253.28294.351"
     },
     "gateway": {
       "update-channel": "Gateway RELEASE",
       "url-template": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "22925a4f01d7c0e8a6b1820fb635584aa1ffd1f89652443243e625a379d31854",
-      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.101"
+      "version": "2025.3",
+      "sha256": "b10cabda93c88d27bcc135a44a1fd98fe60fe8305606d6e75a0d5b736f0df274",
+      "url": "https://download.jetbrains.com/idea/gateway/JetBrainsGateway-2025.3-aarch64.dmg",
+      "build_number": "253.28294.342"
     },
     "goland": {
       "update-channel": "GoLand RELEASE",
       "url-template": "https://download.jetbrains.com/go/goland-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "d122e1f1109f31373d4a479b99278f569da7cf3b9fea88b1b2077c6d598813bf",
-      "url": "https://download.jetbrains.com/go/goland-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.100"
+      "version": "2025.3",
+      "sha256": "d4ee20b5c3df6151d366d6cc9b06b915499ff0c1eb1184aab53a01078908ec89",
+      "url": "https://download.jetbrains.com/go/goland-2025.3-aarch64.dmg",
+      "build_number": "253.28294.337"
     },
     "idea-community": {
       "update-channel": "IntelliJ IDEA RELEASE",
@@ -476,10 +500,18 @@
     "idea-ultimate": {
       "update-channel": "IntelliJ IDEA RELEASE",
       "url-template": "https://download.jetbrains.com/idea/ideaIU-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "2b5504f86c6969ed0564483b6886390cfc1bb1b3ab99e658881d60edf57c481f",
-      "url": "https://download.jetbrains.com/idea/ideaIU-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.103"
+      "version": "2025.3",
+      "sha256": "2146b7f5e33d8eab68d9147a15b6df11b3c07b3e6130f351c0b16069c2e6faed",
+      "url": "https://download.jetbrains.com/idea/ideaIU-2025.3-aarch64.dmg",
+      "build_number": "253.28294.334"
+    },
+    "idea": {
+      "update-channel": "IntelliJ IDEA RELEASE",
+      "url-template": "https://download-cdn.jetbrains.com/idea/idea-{version}-aarch64.dmg",
+      "version": "2025.3",
+      "url": "https://download-cdn.jetbrains.com/idea/idea-2025.3-aarch64.dmg",
+      "build_number": "253.28294.334",
+      "sha256": "2146b7f5e33d8eab68d9147a15b6df11b3c07b3e6130f351c0b16069c2e6faed"
     },
     "mps": {
       "update-channel": "MPS RELEASE",
@@ -492,10 +524,10 @@
     "phpstorm": {
       "update-channel": "PhpStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webide/PhpStorm-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "d05c2e3e9106646bdf93731a034dcd82a359c7a91601d6456ed8ea88a75c3546",
-      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.112",
+      "version": "2025.3",
+      "sha256": "786c2e63740f6dc8f710b00b040ee3f8aae622efd90fba20e3adf5890dabdd2b",
+      "url": "https://download.jetbrains.com/webide/PhpStorm-2025.3-aarch64.dmg",
+      "build_number": "253.28294.345",
       "version-major-minor": "2022.3"
     },
     "pycharm-community": {
@@ -509,42 +541,42 @@
     "pycharm-professional": {
       "update-channel": "PyCharm RELEASE",
       "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "bd1b97e396ed3e880973266db57ecde02af7f6810fcdb3da3899a88806473527",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.106"
+      "version": "2025.3",
+      "sha256": "aa6770f7b336aa9afe43f946d5f34627c1679bdc990e52c09e4d8098d54ab785",
+      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.3-aarch64.dmg",
+      "build_number": "253.28294.336"
     },
     "rider": {
       "update-channel": "Rider RELEASE",
       "url-template": "https://download.jetbrains.com/rider/JetBrains.Rider-{version}-aarch64.dmg",
-      "version": "2025.3",
-      "sha256": "033f8dad94b9fec826ba9bd87025dfe668ef6d063a5cb49e7d33f7122ec2885e",
-      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3-aarch64.dmg",
-      "build_number": "253.28294.88"
+      "version": "2025.3.0.4",
+      "sha256": "4e05adbf679ea1a4954d2e88f8115f7249f912fbcd0c8392cd0cdd1c978860c0",
+      "url": "https://download.jetbrains.com/rider/JetBrains.Rider-2025.3.0.4-aarch64.dmg",
+      "build_number": "253.28294.356"
     },
     "ruby-mine": {
       "update-channel": "RubyMine RELEASE",
       "url-template": "https://download.jetbrains.com/ruby/RubyMine-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "6971de2913d969bd1d3edc775cb88f2ad6507c0c0a62177812ab546bd043dea9",
-      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.109"
+      "version": "2025.3",
+      "sha256": "20d9f220f83a7387e8b236a9587484756bb38aeec33a40473ca5fcccd2e4dd26",
+      "url": "https://download.jetbrains.com/ruby/RubyMine-2025.3-aarch64.dmg",
+      "build_number": "253.28294.331"
     },
     "rust-rover": {
       "update-channel": "RustRover RELEASE",
       "url-template": "https://download.jetbrains.com/rustrover/RustRover-{version}-aarch64.dmg",
-      "version": "2025.2.4.1",
-      "sha256": "0d4fe97c97c4cc66ec2d5a06fccc664557cae181cdf59177c9b24bff29ad5848",
-      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.2.4.1-aarch64.dmg",
-      "build_number": "252.27397.133"
+      "version": "2025.3",
+      "sha256": "7fb3793813e69fb49e7bc7bb5ce8549cb2d12416c52a877b87cf731e39643cfa",
+      "url": "https://download.jetbrains.com/rustrover/RustRover-2025.3-aarch64.dmg",
+      "build_number": "253.28294.352"
     },
     "webstorm": {
       "update-channel": "WebStorm RELEASE",
       "url-template": "https://download.jetbrains.com/webstorm/WebStorm-{version}-aarch64.dmg",
-      "version": "2025.2.4",
-      "sha256": "9b0cbc4745a6e1ec2e9fdff4b3df5a12897ccd814746d515dfd52ccb2744fc4e",
-      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.2.4-aarch64.dmg",
-      "build_number": "252.27397.92"
+      "version": "2025.3",
+      "sha256": "a9e5f96f2697ff40f1dcbe98de6bc6b26156b66ae308bd46dcb7c2bd83f0675e",
+      "url": "https://download.jetbrains.com/webstorm/WebStorm-2025.3-aarch64.dmg",
+      "build_number": "253.28294.332"
     },
     "writerside": {
       "update-channel": "Writerside EAP",
