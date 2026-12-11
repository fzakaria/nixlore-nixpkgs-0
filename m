From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 594.0.0 -> 595.0.0
Date: Fri, 11 Dec 2026 07:22:12 +0000
Message-ID: <600647.patch.166879b0d412@nixpkgs.nixlore.dev>
In-Reply-To: <600647@nixpkgs.nixlore.dev>
References: <600647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600647/commits/166879b0d412e69c23ea684491452dea1eb05b1b
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 1032 ++++++++---------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |   18 +-
 2 files changed, 525 insertions(+), 525 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 7b5172fbb78e..d7b4b75ae07a 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20261113082344.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "2026.11.13"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
@@ -266,15 +266,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.62"
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "1fa3f897a75eb1ec4d5c86c1492dcab486e3a2f51e19543c44b881674a77737b",
-        "contents_checksum": "88edbb4156193e0750f870f04e4e3a975d78b7851412b463c80ed37bc3f1059e",
-        "size": 84141225,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20261002073740.tar.gz",
+        "checksum": "1e3ef1241b229adaf2eb6a7265bc8305d6ecb11b097a6a2f61ec79f0b876b64d",
+        "contents_checksum": "18a27ba05dcfb391f393260d3ac26108699bf21efc572275019333deb6d04df5",
+        "size": 84241819,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -299,16 +299,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "0e776f745ea9bdd7200e483b350a22c6de9e1e8a60f623eb93e4207fbeb28d0b",
-        "contents_checksum": "d518cb2277454f04ef5b8cb1641effdec88ac6abd342e9a0d8c1357a9b3ced11",
-        "size": 89257673,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20261002073740.tar.gz",
+        "checksum": "bf25f72188085b3b93e9f5ca11187ec2444204f49cbdf97431aa390694799090",
+        "contents_checksum": "b0483725b18ee516e332f0355e055b09ffa0e600ae3e1b7553805814a1b7a142",
+        "size": 89349725,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -333,16 +333,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "ab3f30b7ea7c2fc1e6b006922aac2652c5b913f224318c35d769284e9a8628c9",
-        "contents_checksum": "d518cb2277454f04ef5b8cb1641effdec88ac6abd342e9a0d8c1357a9b3ced11",
-        "size": 89257676,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20261002073740.tar.gz",
+        "checksum": "e008e53631e63185ba8b6c1d7a74fa293bbedb249f540383d305a2637382e257",
+        "contents_checksum": "b0483725b18ee516e332f0355e055b09ffa0e600ae3e1b7553805814a1b7a142",
+        "size": 89349728,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -367,16 +367,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "3e3649ccd5e20989bf5bfef671debea9ee6e7bb52b0cdc177d3e25749cbbbfb1",
-        "contents_checksum": "15a8ce50907d4f8e27841dfad96f9bae4dea0dce009dd1052f0e3bd0624c60c4",
-        "size": 75525949,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20261002073740.tar.gz",
+        "checksum": "296fb27bebcb39c4dd186fb7084f310d26b61dbed6961677c7dbf074c5cdc199",
+        "contents_checksum": "2dc28c621abde591e53f0d05c0f15e585d38b4f080fac3e62931c31d9163f269",
+        "size": 75619014,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -401,16 +401,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "330db40c231c29d85c3fe248dde05e5ebd57c36e298c3ffef0497b952df1483d",
-        "contents_checksum": "af346a067fe35c0c162bd1fd2653e254aab7b59ca0600c1055a49afa44eb39b7",
-        "size": 76584149,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20261002073740.tar.gz",
+        "checksum": "1de63c13da182a435031f5412c2234605e2945d1458a0856d35e3e7ade2ce4d9",
+        "contents_checksum": "cf62ab17228e8337b94a49bce89bc3180a5ef70e149be724007c609d2e4e286d",
+        "size": 76668879,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -435,16 +435,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "f795002467695f9f3d6bee6535f2e7565f7f1b4a329d732e7d2fb22c3ff0c8be",
-        "contents_checksum": "f14c8f81521e22a7d40fca018b1ed692fa03e6d04e70bd49189d31506bc141dd",
-        "size": 82360197,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20261002073740.tar.gz",
+        "checksum": "e88dce788b9eeb17ef3b100a0f0b5ba612dc8049ec579c916a047c643872b813",
+        "contents_checksum": "f10594a3c7c19dfbd051e548d2a21ab92fa8fe3c724b0f692e509529aa54549a",
+        "size": 82438738,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -469,16 +469,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "a1461ee19f478c5c720bc16ffcce962f55362e84e5c46f1b197e0b9c315643b4",
-        "contents_checksum": "0cf9419c8afcdde25e60995f39d52f4d5f8e6779b7557523477a578af76ccaa4",
-        "size": 78919883,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20261002073740.tar.gz",
+        "checksum": "659ad7a6b6379db8d086955db1f56717f62727ee7f2e3505292064d22abb0b82",
+        "contents_checksum": "784fbc1035b1f8f2416ed729c85f0e57760c30ea8a3fd0212124533362a9d1a1",
+        "size": 79004822,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -503,16 +503,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
       "data": {
-        "checksum": "1301c8328c0a31500d02801d586cf6e918bec4067335f8613386f936cc9f916c",
-        "contents_checksum": "60504649699fc0098dbec6b8470bd165c13bac2f52fcf6060914754dd3c4fc46",
-        "size": 83067336,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20261002073740.tar.gz",
+        "checksum": "18124febdf05e6d3896ec27daff606881ca4aef71eb459526699e3f22d19787e",
+        "contents_checksum": "ad24eaec180dae12586904b785d58389dd17297eceedb57518c740f2d7fc6473",
+        "size": 83157248,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -537,8 +537,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261002073740,
-        "version_string": "0.2.62"
+        "build_number": 20261204081843,
+        "version_string": "0.2.63"
       }
     },
     {
@@ -834,10 +834,10 @@
     },
     {
       "data": {
-        "checksum": "d7a974f119046f34f618f9e69e7965e96cac546055f6d5a7a43412e942d476b5",
-        "contents_checksum": "f5c84a132ce7cc81fb6f1690c78f58e8638dbf522cdf6ee539ffa21daf46ccba",
-        "size": 166079290,
-        "source": "components/google-cloud-sdk-app-engine-java-20261030071842.tar.gz",
+        "checksum": "359ba0b8b14b4e3623b48faecfc04cfb4bdda5f48739c9d093c1fc0dd70955e4",
+        "contents_checksum": "461d7948f9687a01904f3413a1285703c017d595eaa1af132da0044e94f7ed4f",
+        "size": 156748093,
+        "source": "components/google-cloud-sdk-app-engine-java-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -856,8 +856,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "5.2.0"
+        "build_number": 20261204081843,
+        "version_string": "5.2.1"
       }
     },
     {
@@ -921,7 +921,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20261113082344.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -939,8 +939,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "2026.11.13"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
@@ -983,10 +983,10 @@
     },
     {
       "data": {
-        "checksum": "1a081450db05e92e83118baa97b098af9b3aa3d0edaf004dc844e63e040f2b08",
-        "contents_checksum": "1324a7b5b3d07c5631299f833afda5fad4cb0a4d61d602f926f3a64fc49e7e3c",
-        "size": 8819013,
-        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20261106082013.tar.gz",
+        "checksum": "8365f5d7c5587c354de5a38646f4cfd8bb98f3a4fac121451976e662a15f4b12",
+        "contents_checksum": "dba5a2ff386c667768f6ef1b4ab13ea53cd79084335f48c8959487bae327747c",
+        "size": 8827499,
+        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1012,16 +1012,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "b705972a10196c375e44226a14016cce0e5b2a0a287243b30f587ea4c3d357fd",
-        "contents_checksum": "f1d35e0a365fc2affce369653b7529ee2290ec1cf20294ade20bcea62fcd8890",
-        "size": 9326054,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20261106082013.tar.gz",
+        "checksum": "24f9dcab4c2e65cb89fcb106b5f242a4490abe5d71969d4caeb4804c18d1649f",
+        "contents_checksum": "96a747bd22d5a7fbfaafa607c79e66c354ae6f5d95f3b8d22f46c8f30cd11bfc",
+        "size": 9332772,
+        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1047,16 +1047,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "1878907510d464e1fde206e5acdb94d3376cb6906ffe88b824f99de96222e2a0",
-        "contents_checksum": "838de799e32308dc87693c24ca19c7687eb9c7015b33c0705c4aa214676669bc",
-        "size": 8296699,
-        "source": "components/google-cloud-sdk-bigtable-linux-arm-20261106082013.tar.gz",
+        "checksum": "2045f099bc4e95476ad960c958f9cfde2f1d257468f599d4483a5704fba5102c",
+        "contents_checksum": "9a252ead1d5c151670d80fdfaaab20ad98c0cdab6c15cb7429d7264aaa8aaec0",
+        "size": 8301639,
+        "source": "components/google-cloud-sdk-bigtable-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1082,16 +1082,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "05375fd18c8bcfdd824110c85a94fa758beaa2985903986850d851e50f5f2102",
-        "contents_checksum": "f996c844d8f03f0a89ccab1750f45325f186f75cfdba17ae702ecacd02e732bb",
-        "size": 8769501,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86-20261106082013.tar.gz",
+        "checksum": "1f376250929f75cf92ec454822bc649780dac1a5ac443ea2ee97b957182da89e",
+        "contents_checksum": "007df8139071cc8f7f93af370b202e2de7bf4f1f584d2583e3f10ffceae36bbe",
+        "size": 8773499,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1117,16 +1117,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "8ff15c1ca6bf4a0a325a523a6bf65e992b796840cf5e71444970616f3ec4a51f",
-        "contents_checksum": "ecd7370f7a251aa7399c896002599ffffc1a754ae9d397a3e45dd6d1d6083cf6",
-        "size": 8975358,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "e44262c9b549e4bef69f75c52c3a6a56d61dc1a4c8b93130ed9bb16031b22e56",
+        "contents_checksum": "82f36d2645479049d938fd36a804af102d844e6280408fbd546ffff9bb089482",
+        "size": 8977888,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1152,16 +1152,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "cdfb047fd44231e3b58f0db5944cfccf1744537562388cca2f6d3c000f7cd406",
-        "contents_checksum": "171d0633628b6ed7e723ce4da40fc776293c04bf5acca8de89c392a5c21885cf",
-        "size": 8990473,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20261106082013.tar.gz",
+        "checksum": "536a0f2e1abefbfff2b4797a8d22cf50caf33f039399ef8c7ceed3c156b1da70",
+        "contents_checksum": "03e495c7ef2bb8b6a33f245ca750db978a9a77a72bde3ab98bca2431ecf1ddaa",
+        "size": 8993631,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1187,16 +1187,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "af68d4d01e5e2f97f937fe76928f921578ad96ae9bee6f0a51ed8fe057b3db98",
-        "contents_checksum": "8aa129d8a67a1b521ff6550a04f3f0defdd3f5b7a2c26d979025e01afa6af4e1",
-        "size": 9134131,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20261106082013.tar.gz",
+        "checksum": "2101eb387afd9fa56bf6bb3e9071363c578cadad2b57cbe2ec8eb630613e46b7",
+        "contents_checksum": "d8533ad911cdd4a4d496bc4819d02264ac31e64ef39cf84ad8f91f63ff13e1a8",
+        "size": 9139382,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1222,16 +1222,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "a156ad7f5d295b22fd96f50fa91232a0ae1fc088e219a969dcb5ef02c5b3ed64",
-        "contents_checksum": "461ff896619e8ddce9e9feb777f72ec7eb65c727aab445e96ef2cd64c9a4c141",
-        "size": 2261669,
-        "source": "components/google-cloud-sdk-bq-20261106082013.tar.gz",
+        "checksum": "3bd7ab7c0be75dd6bd685e6714989dba374d4030f3c67488d972da2ed6c5d629",
+        "contents_checksum": "81c44d8f8e9cc5c96d2e77d264229cf7918dbb9c0d3b592eba5609fc0c21cca0",
+        "size": 2261734,
+        "source": "components/google-cloud-sdk-bq-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1251,16 +1251,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
+        "build_number": 20261204081843,
         "version_string": "2.1.42"
       }
     },
     {
       "data": {
-        "checksum": "dec862fd8652d2a15d454df818635cafc80aeb4fe8fb423c8ca7b0560b3d0a35",
-        "contents_checksum": "3dbab724a7738e9da530712fa2a53e340361285de4e02cef4766616d25e4f62d",
-        "size": 2071,
-        "source": "components/google-cloud-sdk-bq-nix-20261022194556.tar.gz",
+        "checksum": "e006fbd2771b94d75b074e9556bad21617fa54c858c2cc937b9b992d0021188a",
+        "contents_checksum": "c6520a8703cb12ceedec9fb10bf5b73576fcd20df29647827e1d93315f5aea9d",
+        "size": 2068,
+        "source": "components/google-cloud-sdk-bq-nix-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1286,16 +1286,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.1.41"
+        "build_number": 20261204081843,
+        "version_string": "2.1.42"
       }
     },
     {
       "data": {
-        "checksum": "16320bad202fb313a2f14b6e6c51b2e83fa63c1a2adad6401dd08c9c0709b559",
-        "contents_checksum": "55a27980a8e64ca368fd1423e9f6b2a7fb99d3e2a8f500bf815497744ebebd9d",
-        "size": 4209,
-        "source": "components/google-cloud-sdk-bq-win-20261022194556.tar.gz",
+        "checksum": "6c621b7ff69d52322a5e52dbd5e55b2e7e5eddb5cecdc6d110a370bcca452638",
+        "contents_checksum": "320c53134adb1eda9414cbf3d4b3a59ffe2fbcbfc764d602c76422b98d68b993",
+        "size": 4207,
+        "source": "components/google-cloud-sdk-bq-win-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1318,16 +1318,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.1.41"
+        "build_number": 20261204081843,
+        "version_string": "2.1.42"
       }
     },
     {
       "data": {
-        "checksum": "da5c7f6238fbbc3646c27e795cfa0cb7a539208872a0a89cbdcdf1245f87497c",
-        "contents_checksum": "40ec9c728b1083351a0df2ae09890ff4ef3af510dcb92ea8589f03ee813253ef",
-        "size": 216028255,
-        "source": "components/google-cloud-sdk-bqms-20261113082344.tar.gz",
+        "checksum": "8be4921ba2d11d441e3ce77a5eec18dd9abe8a2b2bb21e84ad313916a79aab98",
+        "contents_checksum": "af017f60131566c751589e01340f5e10e1bb40c26932d823fc7c1141a43c34ba",
+        "size": 232289008,
+        "source": "components/google-cloud-sdk-bqms-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1347,16 +1347,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "0.2.28"
+        "build_number": 20261204081843,
+        "version_string": "0.2.41"
       }
     },
     {
       "data": {
-        "checksum": "aeb7e4a4a0b5324b74c38a30b76cd610bffe3175dc91e96ef821092b8363a553",
-        "contents_checksum": "e6c2e05e7124bc2fbcf9dea4b732b5828d6e1391202dc6c93637a7bb2e980e97",
-        "size": 2066,
-        "source": "components/google-cloud-sdk-bqms-nix-20261026202537.tar.gz",
+        "checksum": "2583640fc2e780a97c61bf35ec4d94290129bf26617d331ec09454e00e350d00",
+        "contents_checksum": "67811ce41a6fd10482a16f3f03ce513b32dbc2db6fc27b3e63daf0978a276600",
+        "size": 2063,
+        "source": "components/google-cloud-sdk-bqms-nix-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1382,16 +1382,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "0.2.10"
+        "build_number": 20261204081843,
+        "version_string": "0.2.41"
       }
     },
     {
       "data": {
-        "checksum": "3d61c518910b64cd729f2e2a309cdef8104e51a807ba99d4ce3a9834cf0bd0d0",
-        "contents_checksum": "288d6064a2968881461620a66a8747a16bf8281a88b4f37c2b0ea4fe7c79c154",
-        "size": 3080,
-        "source": "components/google-cloud-sdk-bqms-win-20261026202537.tar.gz",
+        "checksum": "a3567c2c1d8be347b21677f08a333b38178201dcd78f5a1c053984546a9a959f",
+        "contents_checksum": "d6eb835436d664b7c40b44065a029f8a4cb53cbc3e0c6e400553d8ff6915d1ec",
+        "size": 3077,
+        "source": "components/google-cloud-sdk-bqms-win-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1414,8 +1414,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "0.2.10"
+        "build_number": 20261204081843,
+        "version_string": "0.2.41"
       }
     },
     {
@@ -1452,15 +1452,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.25.9"
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "c1d2a9dd95ee0d92383bbf9bfcee0f4cd18509c0ba28279546b5ee8f221bd520",
-        "contents_checksum": "06077723c8e695ec546dc02b0038d3fe6c212d7a204b4e3a7aa215c6df5158ec",
-        "size": 23029811,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20261106082013.tar.gz",
+        "checksum": "b776a9a5163ade2a71f090653a7e34d192936f8b98bdd4ffc6e56f7567fcb1df",
+        "contents_checksum": "316b70a026b47e35ecd07698a673853794d78c9c30edd23f9e28267fe2d9095a",
+        "size": 23346295,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1485,16 +1485,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "324b506d902d06495f554c3d1756ed61c6c6d3a839df26032a1be6c23d3de470",
-        "contents_checksum": "0b77bc426d9ea9a0cabae89ad032c75145574944ee2f9c3fc48f01efc387c35b",
-        "size": 24303484,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20261106082013.tar.gz",
+        "checksum": "0d9f92feb62b98ac98909a8c90637a256b91c45fe5937eb2d4a35aa3c88b1606",
+        "contents_checksum": "09c9ea95e22339ad79f59416839319347b0d7ed5258d98e062bd822e7e523b04",
+        "size": 24634177,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1519,16 +1519,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "f1fc18f2d74a186cf930414ac91df380dd8369ceaf7bdceeac1407c75b5380d9",
-        "contents_checksum": "e784524de5612e0d8566d1baa2e1117b11987f38c45abdd2644d000723db16e8",
-        "size": 21331793,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20261106082013.tar.gz",
+        "checksum": "e8cf5d0f20a151ac34bd3f3825d2d400476b1a697963ca7acaca830c489dcc68",
+        "contents_checksum": "298afe3c9e8afe83005f2935f2957fcf503ef9d18b9bc1a88ffd784d075dc77d",
+        "size": 21632968,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1553,16 +1553,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "b4e5bff3a2b960285f3b9f5e0347af1516e4a030842901979b1bc259077b5db1",
-        "contents_checksum": "c83859391e2bc9d9f6bd4e23418cdbdad03da744dc21a8ceec16ac9d2bd07ce6",
-        "size": 22044293,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20261106082013.tar.gz",
+        "checksum": "5b7e99f5f7d365f7f7414485f37547df735adaa5d498e3bca2d031891a8ce16b",
+        "contents_checksum": "bcd85398278b58f0a8b331b2eddddf9afa8bc532db99f63f013c20da08b1cd45",
+        "size": 22349284,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1587,16 +1587,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "890ec3b6dc3e1bfc32a8dc6552e0449c00d88760b3a28e883dfb065948b32bbb",
-        "contents_checksum": "5b2f84208a70d97b8df69f8fab93efed2ca3fd782b9f93257061ca59dc7918f9",
-        "size": 23091037,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "f03ba19ea71a30be02d77cb24c9b7dd12563ebbbe0afde72e6c1b256710d7532",
+        "contents_checksum": "d435a49a26405c59cc5c9ad51b67e12adcd6ac5a3fa0e0cd4fa1d18491650bb7",
+        "size": 23412480,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1621,16 +1621,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "bb118e9efb27437150d4afd2da30d8af5bdb549e2201d8843f688e9e7c7fea89",
-        "contents_checksum": "ac575d5be98862673378d2ac7a2a375a20506a4e0ef360c93ab924fe3e9e6147",
-        "size": 22575449,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20261106082013.tar.gz",
+        "checksum": "1e9ac9363e50ab14a5877368c71de28a462c615802c52f7a195f326ff062e762",
+        "contents_checksum": "f400397681e2d8a2285b7bfa40695fc327f2a6219a048627df2f117516851a41",
+        "size": 22878772,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1655,16 +1655,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
       "data": {
-        "checksum": "0ad6e5c4757f1c60fcd4315a4e1cee9222f454488cee9798f8015c1f22e8652b",
-        "contents_checksum": "00bac8fc2dc81f31f4bc528bc34253dc15bbafee9aedef1e99eb79943ac24cd3",
-        "size": 23353736,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20261106082013.tar.gz",
+        "checksum": "e07344e4aae76cd75da485898c99c8bc1ba18fcfde6013fedc3c560d5030e099",
+        "contents_checksum": "a574706b4ceb0cc53e9bfb8f15d3c7117a419ed4dd466197f60479ec3f21bfff",
+        "size": 23672894,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1689,8 +1689,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.25.9"
+        "build_number": 20261204081843,
+        "version_string": "1.25.12"
       }
     },
     {
@@ -2048,15 +2048,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.26.3"
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "3c2ad94fadd80162c06b24eec73096dbd3e7c4e6260fbccfcc57af40b54081d9",
-        "contents_checksum": "c39875b98007d6966050e3dfb34d5c0317b8ad356d0b2d470a1cf2991623f0b8",
-        "size": 16483502,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20261022194556.tar.gz",
+        "checksum": "9273613024f7c14f4296b4b0d9d72181bd9e2c20b49ed937a1f06135cf9beff1",
+        "contents_checksum": "fba9da0b4f45b7b48ec704f8062b36242a27f4327729602a3dfe463c23c24b69",
+        "size": 17731484,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2081,16 +2081,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "3ad6eccfb573d141b3d7ee459c9102902938f5cdcf3d9bdd51d3c52f5dbbb8bd",
-        "contents_checksum": "9a2d51736705daee73ad3720521a4132c0db21b27b8e7fa378b2f83fc4de1dbb",
-        "size": 17436450,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20261022194556.tar.gz",
+        "checksum": "4753eb06a24278035abe0b199749a5867cd613c8674657b6a039c8318ff7fe6d",
+        "contents_checksum": "0891f0bbaf885fb55ea339a055646a092ab78945c45f92ccd7df8c52d9214b95",
+        "size": 18740509,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2115,16 +2115,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "8a1a9634a8ca9b3baa741e2b62214b31604868a1660809c6442acd7f634922ad",
-        "contents_checksum": "0289559e59b50c45b063d853663a4ae1eed1a264af9e2345ad752977b682553f",
-        "size": 15503579,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20261022194556.tar.gz",
+        "checksum": "f75ed6485b3673e3b86bf699b02c37d2a312828b9634ec9b83f64662561c7f01",
+        "contents_checksum": "a322d5538345e148be83bd481c9640ee10e302224d8a957b7b9ce01a64d43114",
+        "size": 16573287,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2149,16 +2149,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "a0428deb7a892742d720690e447ac2f3f463f6a7cf1a0c520a15960a9c782c7e",
-        "contents_checksum": "9f96d2c0a3c6b14dc2957768e584ca1970537c90bc297f2bbeccde4d901389bf",
-        "size": 16154844,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20261022194556.tar.gz",
+        "checksum": "d50dd3074ddf29c5c112a2ecb74590d7f04a6e524ebb5c12b1e33517aafd13bc",
+        "contents_checksum": "d4543d2d80f9fc3252a832de80b84a3b596be248ce8cc8d9e3d120ea52b40a30",
+        "size": 17207684,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2183,16 +2183,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "f8260ea0d1af5ee1f797322dd0b5ca45847c679cee3c4da99af9ec2953b88ee8",
-        "contents_checksum": "f5329c9084c60286731228626e4861a9c9ae4e436f45adc58690f1af772c7d0b",
-        "size": 16800214,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20261022194556.tar.gz",
+        "checksum": "ca5189ee7f04274ba971bcc2a47a82346eb22825fcd330260b4d6037b91295ad",
+        "contents_checksum": "25c06951a4891176cf8f1d1a19b5a9059f047bd22ead584ac4c8f5d70af72207",
+        "size": 17948532,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2217,16 +2217,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "75ba529ace8a8224a450ebe1a4d8ffca5b95f9e566e11ee077af08d158c0b8fb",
-        "contents_checksum": "085573b85cbbfac3e0310c1cb9df94e64c664b329e63d7a26dee60e9904f744c",
-        "size": 16202988,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20261022194556.tar.gz",
+        "checksum": "c649f0707673d2c7d894a8e562ee586791cdddc7e8122191bd9524c715259476",
+        "contents_checksum": "4cfa8b67096f1c91ff0b9dd060c794742df2dad628631924f63c5c6b2eb1e653",
+        "size": 17265835,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2251,16 +2251,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
       "data": {
-        "checksum": "c2dddee6049e715bb7fea216f5585040362f4479b18a65bf9dc92c9d275ce212",
-        "contents_checksum": "f5cb1385340b128bf9ee1d8c6946a883452a2be270340667c9b96e5ebf1f5529",
-        "size": 16667343,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20261022194556.tar.gz",
+        "checksum": "d4c0f562106befe3764011d1bb1201b0f8421602d80dbe83de3e9c876cfb244f",
+        "contents_checksum": "a99c13516c292ba1367c5e0d57b315a9460e1925af4b902cbf3b2f28c1f8443f",
+        "size": 17817974,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2285,8 +2285,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.26.3"
+        "build_number": 20261204081843,
+        "version_string": "2.28.2"
       }
     },
     {
@@ -2320,15 +2320,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.161.0"
+        "version_string": "1.162.0"
       }
     },
     {
       "data": {
-        "checksum": "3191c681aa2bfc857b82868e5f4cb720294037adeab2b926b27647e2df80d044",
-        "contents_checksum": "cc8e92342da71c7ec7e300367ddcf0c00ec6007633a58837696634564c768a5e",
-        "size": 220137620,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20261113082344.tar.gz",
+        "checksum": "312fdf85df75e56bab94e26a6271248deb0bf24d646153c74d04d52033eba7e0",
+        "contents_checksum": "7b46bee89ed2ffacf434a5c2101678657b0a6fad3292a1e00b8cb34dbdcf0692",
+        "size": 229191144,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2353,16 +2353,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.161.0"
+        "build_number": 20261204081843,
+        "version_string": "1.162.0"
       }
     },
     {
       "data": {
-        "checksum": "e7b8dd24ceef89969080b03a8785f61977873f21425d2a8242662474f6fa39fd",
-        "contents_checksum": "08d92345aeabc9028164bad9f6c58c28f15829634953714853440203c8468288",
-        "size": 230086072,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20261113082344.tar.gz",
+        "checksum": "1f631336718fc5a7e971f8523c24726499a2817b99370e92ef287c7c5c824278",
+        "contents_checksum": "7e9998448976ae351a14598cf5a7688822d9f5df561ea386ebdf130ec510d4c3",
+        "size": 239252443,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2387,16 +2387,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.161.0"
+        "build_number": 20261204081843,
+        "version_string": "1.162.0"
       }
     },
     {
       "data": {
-        "checksum": "5477882c3e26edf29a8911d718a72e3f5195326997e15c4db47668bb8be32a12",
-        "contents_checksum": "574f84e82c2627a1a84355d6a8f49fe0b0c541d64c4a6a841870fe6235987daa",
-        "size": 198312140,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20261113082344.tar.gz",
+        "checksum": "1dfdab86633db742fbe74df65aba44c4890105ee81d504d1c12f1dca11c4fa75",
+        "contents_checksum": "6cf6a2aa4613cb53f9ac7f92ba041042f8a89588525975ea94ea2e94b47f1436",
+        "size": 206243583,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2421,16 +2421,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.161.0"
+        "build_number": 20261204081843,
+        "version_string": "1.162.0"
       }
     },
     {
       "data": {
-        "checksum": "b5657ff32fe7249ff1b8eec5398db844fbbafb9237f80dfbc55ab8e11f7e6941",
-        "contents_checksum": "6366c9d32ef5b3d0fad01c9e551bad89ffd4ec779b7e684ded481128a2982eec",
-        "size": 212260710,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20261113082344.tar.gz",
+        "checksum": "04e3047bad40f4cbe8b87621c5453b0b17cd968015b70dffcd29b0c1f0cbc4f7",
+        "contents_checksum": "fb5021df6229ca6e0733c07f2b24d56b89d47133e690282d89735a563dd8dd75",
+        "size": 220461388,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2455,16 +2455,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.161.0"
+        "build_number": 20261204081843,
+        "version_string": "1.162.0"
       }
     },
     {
       "data": {
-        "checksum": "d5317f8914848142bbe1660b15d3364a11f0178a22e914098818641fddb34d3d",
-        "contents_checksum": "5297e75071aaa1ecdc48f97715a8336e93e46534ff4420f2fd3bff3e1ae96cee",
-        "size": 213724534,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20261113082344.tar.gz",
+        "checksum": "7ed36f6a84e810dcd14b7e8a151fa71c23f8fd8357b3f47d0a84cda722f65a2a",
+        "contents_checksum": "d0b1974232d62521c6c569bf0c35056fbdf1961ff9b44b1e659881a3a5e69980",
+        "size": 221986617,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2489,16 +2489,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.161.0"
+        "build_number": 20261204081843,
+        "version_string": "1.162.0"
       }
     },
     {
       "data": {
-        "checksum": "1c2fdd00db6bb1d60b0cda31eb3eabe2c0c8b762fb5a1aa7e9d2c30ace1e0b50",
-        "contents_checksum": "73f0dc56083cbfacb0202614ef385311d5fefec62688f1f49658493a3448a0ce",
-        "size": 30713902,
-        "source": "components/google-cloud-sdk-core-20261113082344.tar.gz",
+        "checksum": "cfb13ef1c6cae58fba68eb3ebe555611590c8a6faf56a23e4faba0dc32bb6d2d",
+        "contents_checksum": "b5f383ed24d6299da746f9b1a8000829e14cd10c08901df971707960742e9e98",
+        "size": 31136982,
+        "source": "components/google-cloud-sdk-core-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2519,16 +2519,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "2026.11.13"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
       "data": {
-        "checksum": "0e7d184def218336a3850e51d64b3f4d680fcbd8e075e63205ae78296d6884cc",
-        "contents_checksum": "7149ff1e5c3042ed6e9ae8c88c277143ab351f1b91ec3ea2e799ab40a614f2a7",
-        "size": 2472,
-        "source": "components/google-cloud-sdk-core-nix-20261022194556.tar.gz",
+        "checksum": "deef2cfffc049f2788a2b4228543e2d9401eb5e1eb004d3096d6a3b7fcf799c8",
+        "contents_checksum": "116c625ce9f2caa3e66f02545c9ab06df6844409617a27c7dd779a7e11baaf8c",
+        "size": 2469,
+        "source": "components/google-cloud-sdk-core-nix-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2555,16 +2555,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2026.10.22"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
       "data": {
-        "checksum": "5e6f7cfbb8f407487071381b4a0f64af1d108e4771853a69819a4accb54459e6",
-        "contents_checksum": "942ddd2442fed315e7fe780ca7d387401b7bc873c49367a5df25d97f721985df",
-        "size": 3604,
-        "source": "components/google-cloud-sdk-core-win-20261113082344.tar.gz",
+        "checksum": "4db78f0a12edb6c11c646c6ed095e94599f793aa84f80fb009969dcd148ce1d8",
+        "contents_checksum": "6d8408e634a5d7d34529ae0caa43f2499cb903472d590198fb399ee8dd5b97d8",
+        "size": 3669,
+        "source": "components/google-cloud-sdk-core-win-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2588,8 +2588,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "2026.11.13"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
@@ -2827,15 +2827,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.25"
+        "version_string": "0.3.26"
       }
     },
     {
       "data": {
-        "checksum": "8cd70e8c053a6f1be40b487d16857c9196c81f4d917978f1e9d70cc086200420",
-        "contents_checksum": "83a327ac0562c3c350939f0d772643e892a597d433a3d82ed2b3dea6e0cd9e75",
-        "size": 12815017,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20261106082013.tar.gz",
+        "checksum": "59661555a9c2562b330662c9abd80aa5062783c96f52d87ce65268bccca8a140",
+        "contents_checksum": "7590cde8277b9b1f0fd61c9e89118ad0b3dad782d1a3aed006bdd31b735494f4",
+        "size": 12815009,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2860,16 +2860,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "0.3.25"
+        "build_number": 20261204081843,
+        "version_string": "0.3.26"
       }
     },
     {
       "data": {
-        "checksum": "5b563debe40bfc57dd4c64e320d80b2c1ed469b46dfd8c66e00b6e4095691846",
-        "contents_checksum": "e690bfaf2f385075e477dcc8bd6501825ff78933652029e1c8f5851fb2f429bf",
-        "size": 14014742,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20261106082013.tar.gz",
+        "checksum": "512b3d642fc787dee1fc5c576ad0b1ab7795f480d3d53f16eb721680fea30fdf",
+        "contents_checksum": "0276c517a52aef7b83cbc6a7f275627d03142d085066c7a6e1ec41869dbdb83b",
+        "size": 14013442,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2894,16 +2894,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "0.3.25"
+        "build_number": 20261204081843,
+        "version_string": "0.3.26"
       }
     },
     {
       "data": {
-        "checksum": "843e1f09f1257354276976ed2baa1eead2fd61f485b0c9e059c3a86daca5ce48",
-        "contents_checksum": "0b326e4019ec23c39724fdcf22cc96b2265a71bb16175a968e32f0d6ff31e1cc",
-        "size": 15032028,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "1148502bd179f7e44ab95922b9031332d06af415559d4fe01957d0fcaca485a1",
+        "contents_checksum": "64382054066c7740b90a8e6d9e4a79567f17adbd96f20e8b893c9ab5bdcb0b2f",
+        "size": 15030583,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2928,16 +2928,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "0.3.25"
+        "build_number": 20261204081843,
+        "version_string": "0.3.26"
       }
     },
     {
       "data": {
-        "checksum": "0d3c4f23e646832b23105b3ff4c4ad8a380b758cd6fc220c637a6cf5a78a03a3",
-        "contents_checksum": "62acbd6edf8ec95114f01fc31e9466a1dd86866478cf44318aa725516beb018c",
-        "size": 13398536,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20261106082013.tar.gz",
+        "checksum": "d265080434dc1bd23f33a50c93061bae68b363dc6712d1c1a092597728321a7f",
+        "contents_checksum": "6dc7edfc0930192e1df28dc44341032fcdb3dc9ddb23392ab4fd2a1184db7352",
+        "size": 13397920,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2962,8 +2962,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "0.3.25"
+        "build_number": 20261204081843,
+        "version_string": "0.3.26"
       }
     },
     {
@@ -3035,15 +3035,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0"
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "e26abbb067a73858fd55d2d04fd961663118ddf07d849cd86aefea9a0844025a",
-        "contents_checksum": "e35ddb10ffdec4b287b5e5179a2c453adfe765981db96d3b4177adbd764adf6e",
-        "size": 1549730,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20261016073856.tar.gz",
+        "checksum": "5056b544f2d02a4a1065cd5476eaa344f89807ca914f7b40270a58e887c1d4d6",
+        "contents_checksum": "080755d75c7ab3b450fa773d3c28448e36d61a55b3bdd8778dc7b600208f8716",
+        "size": 1549618,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3068,16 +3068,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "38866019839f6318915196403563db8450c76544188a33cacd81c31ede2bdd03",
-        "contents_checksum": "fd1de5f409c29a5fd73348dea6a3462a1f3068ec968ec17d3feaa44d63dcb3c8",
-        "size": 1644781,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20261016073856.tar.gz",
+        "checksum": "f8a7032a4d62f05f881af4b7d62259467fa02ab5fab7f8612a539a123caff93e",
+        "contents_checksum": "33410866384f6ba64f75c594d576fc85d3446a117db5c67583cdbca2e1c69501",
+        "size": 1645266,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3102,16 +3102,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "9fe0d1fe2ca0e8f04a73421faadbe6b5b890d4b6584660d73660f9448caf033e",
-        "contents_checksum": "6a8eafe65ba1c85fafb34b8399043db74bc096613a8571da35832c809e6b6cca",
-        "size": 1488265,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20261016073856.tar.gz",
+        "checksum": "b0888bd6b47b556f99a971d2f67bc640dc55dfa61ddfd9f90c522f8ff531cebc",
+        "contents_checksum": "1d6fcdfd4d8a21be01476497088122bb620266331a7927c23cd1283b5f2ffe28",
+        "size": 1488385,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3136,16 +3136,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "0ed416948851714c80d8e4d22c829df6b3eedeaf0e916fb9f55852be61fa0475",
-        "contents_checksum": "3a363914e9f5360071b0da4c56c2e9f7771eeea48390371bb000b14f5a2e5c08",
-        "size": 1523798,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20261016073856.tar.gz",
+        "checksum": "fa519c87f6cdd1afc50a809eb7831d6f14362352526a27dbc3dbb75d079e9258",
+        "contents_checksum": "abcafc2a21bedbe389ded9e51f5d6d1736ff6a7e01fb713bfc3e4c15866c0f5e",
+        "size": 1524328,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3170,16 +3170,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "09ff51e9c02740f21b0b3d0943a83d007e46273e0c6a4590cdb0aa874cd55018",
-        "contents_checksum": "cb6adda3388f3fa109d1b4170484cb37fef030cb74df84f330bbe9a6b7d1845b",
-        "size": 1612670,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20261016073856.tar.gz",
+        "checksum": "0c96c0c84d2761f2a15ed9b575e3ad2b506e1f864366024c5ecc5d44a7f12594",
+        "contents_checksum": "b1158f1e0ab8526d2283afbb149cb4eee1088b8e077dbad4b5fda19b0aa0201a",
+        "size": 1613091,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3204,16 +3204,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "ad82e6df654f28dd6d3ed882c0262f144e2433794727447715a5f11176869ed9",
-        "contents_checksum": "98fcc84910b69ded81dff2b5a929d7083918895c3aba9b013aec6f526b44dcc1",
-        "size": 1600529,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20261016073856.tar.gz",
+        "checksum": "3d9274b1523109715857b01a2ee64f2f3fd2ac23553765b5927f95029e8c85d3",
+        "contents_checksum": "c5d89b79315ecd68200209b6bdb53eb5e93cba740630eda14b791e80c8bd817d",
+        "size": 1600783,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3238,16 +3238,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
       "data": {
-        "checksum": "2a466679321595b7479c29cf67ff74c6beabf918dbce11a927d01ab5290439fb",
-        "contents_checksum": "bee3b526ff51d068d3a89e29c6153b6ade45914ccd3b0586578aa0d74e4d7ef4",
-        "size": 1667293,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20261016073856.tar.gz",
+        "checksum": "2432f42a24bbf7d6adf7636f7736183be1a5eeefc1f9637244d75382e73b7e22",
+        "contents_checksum": "4d1d2e31788eaea918f5e9ffb0c17895e0f7227efca2022c1b6aff14aa22604a",
+        "size": 1667233,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3272,8 +3272,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.0.0"
+        "build_number": 20261204081843,
+        "version_string": "1.0.1"
       }
     },
     {
@@ -3348,10 +3348,10 @@
     },
     {
       "data": {
-        "checksum": "da085036b39328aedcf43423e29676f40a7743c593f7165d1e5d7bc0e56d2b69",
-        "contents_checksum": "ead3dafc49416ff1cf7f6b42fe2a6068c2eff3c5985ff3e9a73aaccb5855c638",
-        "size": 7387484,
-        "source": "components/google-cloud-sdk-gcloud-deps-20261106082013.tar.gz",
+        "checksum": "df30b805834371c631231aa6450b0a0503c264d3041421ea026df0ffcd6f0305",
+        "contents_checksum": "07088b1835ac6a89e26bf7e4084959cca80cbfbdcd89d93f823045a87aab9cca",
+        "size": 7464697,
+        "source": "components/google-cloud-sdk-gcloud-deps-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3376,8 +3376,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "2026.11.06"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
@@ -3659,10 +3659,10 @@
     },
     {
       "data": {
-        "checksum": "57ca48ddd3e0f5468a89af5ae1caaaed0b321c4d262a695fb452953fbf80aea2",
-        "contents_checksum": "8b12d2439f58f79d04800a429bd3fa40849fb6fe45104efdcdbdc05a51760038",
-        "size": 14376382,
-        "source": "components/google-cloud-sdk-gcloud-go-linux-arm-20261113082344.tar.gz",
+        "checksum": "b0f79c8ac99beba04fa97f6c0cb87ae866c985be338c83f3659f3dd5e1dab72a",
+        "contents_checksum": "cb9ae61ef6332f14efc35d0354352a6f3227d71abd139a10a04d54feecbbb4c3",
+        "size": 26882629,
+        "source": "components/google-cloud-sdk-gcloud-go-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3688,16 +3688,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
+        "build_number": 20261204081843,
         "version_string": "0.1.0"
       }
     },
     {
       "data": {
-        "checksum": "e412249db2b46105fafb5ebdff53cf854a9675e3b7ddcf716541fbdd9f5d044a",
-        "contents_checksum": "8a65beba58047825c61026727e68213640af20c1ef5ef93d54e20ce402fbf1b3",
-        "size": 15174032,
-        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261113082344.tar.gz",
+        "checksum": "5bc6a116bdc3e485fbf08c757711871b53973b90de2df0dfa69ea9f24574505b",
+        "contents_checksum": "866a52344ac6f807c12d7333d16d8a9d9d0e23ee6c7765a0d4a9844f8c119ee1",
+        "size": 28631538,
+        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3723,16 +3723,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
+        "build_number": 20261204081843,
         "version_string": "0.1.0"
       }
     },
     {
       "data": {
-        "checksum": "2f7461689b0ae2efdca7aebd62a80c7211f215d73f852f6d5eeeb1e5a1a77aa9",
-        "contents_checksum": "da5d12b003736890ca374aa996e4fbadd853122bf7b5691bd8b8414d013e5c91",
-        "size": 15520020,
-        "source": "components/google-cloud-sdk-gcloud-go-windows-x86_64-20261113082344.tar.gz",
+        "checksum": "cb3cd831a2d7f044dc2645a1f969984e2727a4a71b678497307bd095db900b69",
+        "contents_checksum": "6517828661090828d947f1b5ec9e08090e6a9a21ee5694f44ca5127341bfe77a",
+        "size": 29499187,
+        "source": "components/google-cloud-sdk-gcloud-go-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3758,7 +3758,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
+        "build_number": 20261204081843,
         "version_string": "0.1.0"
       }
     },
@@ -3901,15 +3901,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.5.21"
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "d56c952f6e39707930cf14537351902ca9289299675ea8c0e1a77a0766e7c390",
-        "contents_checksum": "d515fbdde3ce56a24a55a9a9f8562616d15cb9b39e390b062550066ca5506a4d",
-        "size": 3845163,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20261030071842.tar.gz",
+        "checksum": "fd7ba795e9ebe4fbb6738f97d72dca8be7de20b24352a862dbf7ee5834a13724",
+        "contents_checksum": "cfafaa0d6230d071110ee5cbc7104e6e91915a41c3f5b24e44ecca8b2908af54",
+        "size": 3847228,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3934,16 +3934,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "5ac7dbdfa9e3dd76523baeb0b897f80e67814107b9ce44546b1d590c27a632bc",
-        "contents_checksum": "c81140da84558c046e96acbd5f62a632289e56e1ac9e781b7591a8220aaada56",
-        "size": 4208144,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20261030071842.tar.gz",
+        "checksum": "ba21bfd7baf6ca5ca24b426472706eac11553d29656dd26db6df3b15c6d8b479",
+        "contents_checksum": "e832a9782979dcfb62eccc36e8c26af2bf969e81741ce620f3c9fa87de07bdb2",
+        "size": 4209714,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3968,16 +3968,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "773ce0d886108cc47d19816449948b4187bc2b54bb26ec55729e2f34e3f45dcc",
-        "contents_checksum": "6440c9a73fcfb43fac63e730d7b1e97283a72dc22f618bdab761fff6240d2767",
-        "size": 3706614,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20261030071842.tar.gz",
+        "checksum": "e138f7ae33eb4b7ada811034b37dde90aea0c670d4e378ce12d999901affabc0",
+        "contents_checksum": "9c77e4c6d072f2f84e264f583cf287c068e1eb76cfe17117063507137dddaf7c",
+        "size": 3708688,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4002,16 +4002,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "e7d0f52c9ab92b4010ad363f4707f53ec6d995ce49be67167e9df47ce2ecf005",
-        "contents_checksum": "8967e906be57b401044337da258842eff0e28715eb9370ec12d1e99621aad32d",
-        "size": 4011679,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20261030071842.tar.gz",
+        "checksum": "fd2107a6fa2d24d9465c0c379b9952987916dfb6e2cbf470b2376f4633d15514",
+        "contents_checksum": "0f980ff1704b66b9afad7777e8f701a417bd6aeef9e3504a705886985d79f53d",
+        "size": 4013632,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4036,16 +4036,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "b8d3bf3ebce3aff0146d85457146869ea66da7dc62d291e176cb88b6e73dd452",
-        "contents_checksum": "eef89cc09ac7b31df3433fc818a6567f6419493bb8c7a8b290ac87a8575e6a46",
-        "size": 4146699,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20261030071842.tar.gz",
+        "checksum": "2489779e03656aaf4b850913651e31c5cf003e048a3723456b50193c65475cf5",
+        "contents_checksum": "4e24f0035941b82fe76087a6da7bdfe7ad8d7f862f7b01d21955dee743640220",
+        "size": 4148169,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4070,16 +4070,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "903efa44badddef128aa4ca2749af4f175b8f39b0acbae8db0589f6e1d4a602c",
-        "contents_checksum": "f05827537098b9343c5e282a09e2bb874e5002ad307fa180070699bc8b0e106c",
-        "size": 4196799,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20261030071842.tar.gz",
+        "checksum": "c5048fa4a5debff6a6ab87bf68b17de5d981d151e0d546cff93501e94380c6c0",
+        "contents_checksum": "0093659a87fa286d80fc5d3a22d97988d30469fa80352de91fd17c374561d0eb",
+        "size": 4198411,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4104,16 +4104,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "476be98558b9731b13f74139dd5dd8e5969d2e61a4f2a892346a52a104e2633c",
-        "contents_checksum": "cb80c2f1ccad6eb01208885cb1135b6166c088985519cc6017f2b9794f8bece7",
-        "size": 4249071,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20261030071842.tar.gz",
+        "checksum": "ebe394c7679ac0cf6960f1bdaa63b0d857b928cbed56763b80ec0ec1993b4b15",
+        "contents_checksum": "24fb36860c8abd7dac22a27d5dbd77521c279da009fb748e36aa9cc8b862e7e2",
+        "size": 4251007,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4138,16 +4138,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "0.5.21"
+        "build_number": 20261204081843,
+        "version_string": "0.5.22"
       }
     },
     {
       "data": {
-        "checksum": "281eb9ad6a74eae1266ddfabede10317d9d31015c49ca6632361268f72238a3d",
-        "contents_checksum": "07059becebb71a80da669e7a74d21c7989c89dce3b920a541e6bf233f1407a15",
-        "size": 12818389,
-        "source": "components/google-cloud-sdk-gsutil-20261022194556.tar.gz",
+        "checksum": "f39d4b644b31b121d82f321ca103d9963578bbc43971d632b3ca5d5ea69440a6",
+        "contents_checksum": "5b641099706bb66f3a5bf392f84de78433c4f1df046f525cbcf420a75a8b4ebd",
+        "size": 12818624,
+        "source": "components/google-cloud-sdk-gsutil-20261121205138.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4167,16 +4167,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
+        "build_number": 20261121205138,
         "version_string": "5.38"
       }
     },
     {
       "data": {
-        "checksum": "2e0a37e34f8347c64443b3da9efdc6e66ae5de391efde4ae263d0687284fc597",
-        "contents_checksum": "bcd4cdf646ab7b30c9ed51cf2635ede515130915ed677627cea9527d70a8d8a0",
-        "size": 2084,
-        "source": "components/google-cloud-sdk-gsutil-nix-20261022194556.tar.gz",
+        "checksum": "9c66c33df685e3c7bd20143a3fa06be2d8978ef0b3d6e2253d6202f6d678ae1e",
+        "contents_checksum": "f52500a5e7db73f0995d9ba4db28ce35cd6d3e02781f32a085324735a831bb54",
+        "size": 2082,
+        "source": "components/google-cloud-sdk-gsutil-nix-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4202,16 +4202,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
+        "build_number": 20261204081843,
         "version_string": "5.38"
       }
     },
     {
       "data": {
-        "checksum": "b7ea963ed35733979953e49d512d1eb90338b99241a42e6f5f23124d251e0692",
-        "contents_checksum": "871185920b6823733ae3e8bade0de690886d755b50629e8a707d0357d415575d",
-        "size": 4264,
-        "source": "components/google-cloud-sdk-gsutil-win-20261022194556.tar.gz",
+        "checksum": "0c297fdec20bd34eaf22c3c435044c212cbfdf2656a45e1973fb955c3ff409e3",
+        "contents_checksum": "a5f72df78dd62d4e6a6160df936a36f8c9a5addcf670bbde05731d7f14141369",
+        "size": 4263,
+        "source": "components/google-cloud-sdk-gsutil-win-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4234,7 +4234,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
+        "build_number": 20261204081843,
         "version_string": "5.38"
       }
     },
@@ -4267,15 +4267,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.8156"
+        "version_string": "1.20.8168"
       }
     },
     {
       "data": {
-        "checksum": "770cac51d7a96cb09d3a33d58f3a5cce69aec4a12e649774f03599b368774f5e",
-        "contents_checksum": "dccb1a0da482a4f8b62a8da7316ceb3acc320908c3209806a45b36fd42da715d",
-        "size": 28540905,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20261113082344.tar.gz",
+        "checksum": "555ed21d8dead595ca459c9502e09f8639f43f2b2a9c8f8bc0ea84d79c613562",
+        "contents_checksum": "16934e4086926eaac1ce62500aff3ddf7026dffe3c8e5f642222c90ec5c68d0e",
+        "size": 28545345,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4300,16 +4300,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.20.8156"
+        "build_number": 20261204081843,
+        "version_string": "1.20.8168"
       }
     },
     {
       "data": {
-        "checksum": "1fd697590cdb1c6a8710238f6cbc1930cfc1e143186a8431ad7a4cc0ef932228",
-        "contents_checksum": "5c9bf09bc3b5cc3318b643701999e40c665d2a01c315c1fe9c42f86d08fcd06b",
-        "size": 30712076,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20261113082344.tar.gz",
+        "checksum": "9ed1adc8ca5815821c771489ec9d69b9bb4d02333ef3aad6e01719196ac6f944",
+        "contents_checksum": "57e451ffab496d0bf0564bec0ac9d87fcc61067257323ca37cf850ba72009fb1",
+        "size": 30714721,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4334,16 +4334,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.20.8156"
+        "build_number": 20261204081843,
+        "version_string": "1.20.8168"
       }
     },
     {
       "data": {
-        "checksum": "24d6882e7edff3890c46cdbe40c5a51a33f06bcf61963871522f5ee7599e23cb",
-        "contents_checksum": "bf7b37947a2aaead43e15e9a0d630ba435f05c793b70ca478b2931d2144fb47b",
-        "size": 26652825,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20261113082344.tar.gz",
+        "checksum": "36ac27d86ddd6c87c22b85b8055699812740de1c30bf513b2f2ff044f521af47",
+        "contents_checksum": "b16a89875f0f6e790ddcf013798fdbc1cfeb9ab8e1414dc4bba0b1bd108d3fbe",
+        "size": 26661877,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4368,16 +4368,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.20.8156"
+        "build_number": 20261204081843,
+        "version_string": "1.20.8168"
       }
     },
     {
       "data": {
-        "checksum": "3c1d998838c8105c82e2fe0028e327af447ed67b66731d107bf862f3dc88b20d",
-        "contents_checksum": "1b8bb50889a0a6d1fea7c358b3034e47b610591a410982a77f50639e80d8f459",
-        "size": 29612929,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20261113082344.tar.gz",
+        "checksum": "73e82fe36cf74138673b95fe212bd6a839e941c3f39ea0cdd387204d7d00a6f4",
+        "contents_checksum": "2a52972dc870521e59d9d7131354740ea6a82ef7a941290f90f3d6265da0cb58",
+        "size": 29623363,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4402,8 +4402,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "1.20.8156"
+        "build_number": 20261204081843,
+        "version_string": "1.20.8168"
       }
     },
     {
@@ -4442,10 +4442,10 @@
     },
     {
       "data": {
-        "checksum": "23168778b163dcf4d883f449d8516b97659268ad6362877864d1b31e28950be7",
-        "contents_checksum": "5aa59dcfa2e1753e6cedd24b78db3e8a720f0a8b8153df53eec82612c7cc91dd",
-        "size": 115745244,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20261106082013.tar.gz",
+        "checksum": "b7235e62c2d13442877d850857af0bb0c94435d1b0026a13a56d93f5add43d55",
+        "contents_checksum": "06e070819176eb714a17df6d6c90a342e6853006bac42131f49db38d9c7fabf9",
+        "size": 115987007,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4471,16 +4471,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
       "data": {
-        "checksum": "d23e44c6ea8dcba1ce305c4416c2bbd657d5f87395b7d3ec2032121ac8f03a98",
-        "contents_checksum": "bbf966e42a295260fe5007b1dde0dbb89856acc5b01f7cc3a42ca29b85b6a27b",
-        "size": 127011478,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20261106082013.tar.gz",
+        "checksum": "b6dfcd6f486fccf29f1e15b252bfb6ea7dfc1487959c951aa8dbda71ad34f64b",
+        "contents_checksum": "50e592fc4df9c70ddeb60252bbd8267bb00362a24942191dc9a8eafc49b34191",
+        "size": 127300038,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4506,16 +4506,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
       "data": {
-        "checksum": "8cdacd7dc8f6f230af9df0118741fd7115b0cef227882f9dc028d215464a17f7",
-        "contents_checksum": "59291fc4993bb4ecb7cacaa40ccf59218bf7f14089f47ff566001bbfbc567f99",
-        "size": 110047196,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20261106082013.tar.gz",
+        "checksum": "58d3294c8f9d38e282cc09ef8d21f0629ffa5704b42b3fceca793558d2a7f2f7",
+        "contents_checksum": "092ef4726014f304abf67c9eae6746f2b88415362f712f1accc2df34031d614e",
+        "size": 110291112,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4541,16 +4541,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
       "data": {
-        "checksum": "265e797e9fdecc50ce94d3f5be8bce634e9eeb342944f42537ac665cb8e546b2",
-        "contents_checksum": "63ecc6599a496fa81f6d3b14784c042c1d4fd95769bd014178157ff5f3e685c6",
-        "size": 116201011,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20261106082013.tar.gz",
+        "checksum": "26365d42a20d433d9bb26faaef6988a14edddd5bafceb273e0043e4b7c6c774f",
+        "contents_checksum": "32dd18184b1928e005d79a99efab16c9c585792d215df7ac7a04e3e9cd9f7d68",
+        "size": 116450373,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4576,16 +4576,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
       "data": {
-        "checksum": "dba8d982c6ad0476bbbae999500965cd8600bd4cb2a0bce750197ce9a8c2adaa",
-        "contents_checksum": "a5a2930f31ccb3d9bb459770f4db3dc32e9ff353048452aeae836b5bcf6792d6",
-        "size": 124407966,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20261106082013.tar.gz",
+        "checksum": "7394082f41c6b637158802944a6998f148f8eb1e7f5ad6f673fe764319a6cdcb",
+        "contents_checksum": "d36b66a19c8c64485aeae8aaff2df198cc38689594e2d00139315cb900559c0d",
+        "size": 124688289,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4611,8 +4611,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
@@ -4821,10 +4821,10 @@
     },
     {
       "data": {
-        "checksum": "f9070afb01ef43f58a9c1744345eb83174628ecf2893d0dc1b38560e0d160e80",
-        "contents_checksum": "822fe014fc3040cbacfd59b2f592cb6104223df6dd347f3108ff43486176a444",
-        "size": 122445822,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20261106082013.tar.gz",
+        "checksum": "b58e519b02d1475e21aae74371182ef3af8c29cc5bf2961366238dd3a521f148",
+        "contents_checksum": "df4d4f859306d3ee0e9147aac6cfd497bf2da47618e327e56cbe69bf12f63cce",
+        "size": 122693365,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4852,16 +4852,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
       "data": {
-        "checksum": "5f79ad4a95b42d073cb160c43450a2e42d3bb6c72de9f311b35a44b2e2c8d75d",
-        "contents_checksum": "6ce8affb92c1c58faeb7b2c7b846b8b282a1ef6e8f6c75d9c42a09f64a8af21c",
-        "size": 127725636,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20261106082013.tar.gz",
+        "checksum": "2e2efed40f5de827b676729b9b34ad4310d1b17ce057cc7fad6dd0ee729e3b91",
+        "contents_checksum": "d820610f80da9e0c36f942e6cc07d70f41c9135a38f812b28fe544171babcb2f",
+        "size": 128024130,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4889,8 +4889,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261106082013,
-        "version_string": "1.36.6"
+        "build_number": 20261204081843,
+        "version_string": "1.36.7"
       }
     },
     {
@@ -5795,7 +5795,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20261113082344.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5813,8 +5813,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "2026.11.13"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
@@ -6660,15 +6660,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "4.0.9"
+        "version_string": "4.0.10"
       }
     },
     {
       "data": {
-        "checksum": "6412982d3cdf7a13ab7cd8ceaca31803ec9b8c6986026f37f8e9c9eb769c8745",
-        "contents_checksum": "9b3b08b47a6fdc5b3382f3bf71976c92ffeb7b895b73d65ed476c5a9d67e0a78",
-        "size": 43633580,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261113082344.tar.gz",
+        "checksum": "7f208e2bdaf29c56e5ae01e89500332c45b43e67828e58cb114e00400122dc4c",
+        "contents_checksum": "f200b1077ad750ff87efe2af1abff8efaa57744b3c5ab84953564f85b3244e47",
+        "size": 43784213,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6693,16 +6693,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "4.0.9"
+        "build_number": 20261204081843,
+        "version_string": "4.0.10"
       }
     },
     {
       "data": {
-        "checksum": "9c9371c5f82e735e810cccbfee68e98c6e2b596d07a3ce0a6aa29c3c530b95d5",
-        "contents_checksum": "46b5708864fd9135f6d552596843c9a8683af21cdbcc3bc5f5be1581fbd4b8ac",
-        "size": 46669363,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261113082344.tar.gz",
+        "checksum": "dba6c4277b1f944b9ba789b02e5553644acd8f1c9f3f0c4729233a2860448111",
+        "contents_checksum": "bd0f174c9a72f749c0024dae9deaadec6b5b9f6c84d9b1fc5f340cb52278a464",
+        "size": 46794954,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6727,16 +6727,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "4.0.9"
+        "build_number": 20261204081843,
+        "version_string": "4.0.10"
       }
     },
     {
       "data": {
-        "checksum": "67d0deb9dcc7039c6c965c788547fc46c29bde37a13bfba2178a8cfd38daedb4",
-        "contents_checksum": "263a6425f9288fcc4579578055425786df1dd1789046c819931b65387518a656",
-        "size": 25196484,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261113082344.tar.gz",
+        "checksum": "7bf5a9e8c279ad2cf69ab290859390528eb90311791ddb0f645f3aff4ebe6d79",
+        "contents_checksum": "376877055cde29d46eaf756d40c0d1b23ecdbc945f000e73f82ceffc9824bf29",
+        "size": 25270336,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6761,16 +6761,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "4.0.9"
+        "build_number": 20261204081843,
+        "version_string": "4.0.10"
       }
     },
     {
       "data": {
-        "checksum": "6807eb1c4e8f984c98169b62c69a02a1640bd59e9d22a8420160f1d705213863",
-        "contents_checksum": "2b233c71e7b6e49cec55905011c54bb68c0456957c820264f3d029d50c9d369b",
-        "size": 42490171,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261113082344.tar.gz",
+        "checksum": "07851709382e2ae348b62a5ef7846a496d3892b4b1514f568a1b6960e49bd728",
+        "contents_checksum": "9767097574c39db28c6983f6a12d45f5b86f5d2616e59b09568c22df17c996de",
+        "size": 42610282,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6795,8 +6795,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "4.0.9"
+        "build_number": 20261204081843,
+        "version_string": "4.0.10"
       }
     },
     {
@@ -7060,10 +7060,10 @@
     },
     {
       "data": {
-        "checksum": "8bef806d15f057cb9414f2212e4b6bd0940bb9d7d4b5416a27d6e8e1982be948",
-        "contents_checksum": "90d2a26ec0ae7074c5703755dd374d42d92c9086db2357d39fd9bbb8f8b730b2",
-        "size": 137315016,
-        "source": "components/google-cloud-sdk-tests-20261113082344.tar.gz",
+        "checksum": "5dcb5e8bcaf5acba37d86906dc51eed18b9b3787cbacf803201849a68f1045b2",
+        "contents_checksum": "224749e3d7975f72f588e1dde213874184e3817161d6b71dfa841d3d849da34b",
+        "size": 140816907,
+        "source": "components/google-cloud-sdk-tests-20261204081843.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7081,8 +7081,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261113082344,
-        "version_string": "2026.11.13"
+        "build_number": 20261204081843,
+        "version_string": "2026.12.04"
       }
     },
     {
@@ -7235,11 +7235,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20261113082344,
+  "revision": 20261204081843,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "594.0.0"
+  "version": "595.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index 06b4741c7ee4..55eb63583a25 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,23 +1,23 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "594.0.0";
+  version = "595.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-linux-x86_64.tar.gz";
-      sha256 = "1q3bkvmir5jw7gfqmljkfkyxffwzah4py91lrngly9dpxxzbbbyw";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-595.0.0-linux-x86_64.tar.gz";
+      sha256 = "1d4xl28cd64g3x3lxh8jp0f2in0lcfz53glhlky2ci8n4ighmqpi";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-linux-arm.tar.gz";
-      sha256 = "038kncgcnj0wjcvy2x8nckgx7fnxxnxdb9gyajsa1yasdpym91fh";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-595.0.0-linux-arm.tar.gz";
+      sha256 = "1q895hw183g41ynsclxap1py99y9xvqsygjlz1775fn97aw3p14h";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-darwin-arm.tar.gz";
-      sha256 = "0mxabd68pn751215ysp1xk83xdzrw0f9gfw2zcfiq69736ixa0gw";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-595.0.0-darwin-arm.tar.gz";
+      sha256 = "0j3vi14xyn41wfx57lrm0rvlx7pwmjwmy2bz5zmhmhmzbpdy46fh";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-594.0.0-linux-x86.tar.gz";
-      sha256 = "0mkqqrcc2hmp12z658gm6fj16lp6s9dyh4hbdjsdfgln56asfr41";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-595.0.0-linux-x86.tar.gz";
+      sha256 = "0szfv7kd4nand29v7vc21c96n4asa24kmaf09fhn8ynpjnx5ssyd";
     };
   };
 }
