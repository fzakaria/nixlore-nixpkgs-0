From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 592.0.0 -> 593.0.0
Date: Wed, 11 Nov 2026 17:02:43 +0000
Message-ID: <586816.patch.f6f3d5a3e282@nixpkgs.nixlore.dev>
In-Reply-To: <586816@nixpkgs.nixlore.dev>
References: <586816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586816/commits/f6f3d5a3e2826f971fa3c2f5960dc8d7a89794fa
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 704 +++++++++---------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |  18 +-
 2 files changed, 379 insertions(+), 343 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 545ce662a7cb..cb59b0ded5cd 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "73eeb0b0222c8c72ce1cbba3c2ca787d7d89eabc5226463fd59a404f76280138",
         "contents_checksum": "a0096c5a5f0a315397d46a44d19b63f26bca1607a833260032e1efa03d44c9a7",
         "size": 761,
-        "source": "components/google-cloud-sdk-alpha-20261030071842.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "2026.10.30"
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
       }
     },
     {
@@ -58,15 +58,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.2"
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "43e4a38901f9f3c7aca9ff3c9d6fb917fd46d8dc8cddd9ac79693fe37a37e646",
-        "contents_checksum": "fbf94b7c8c316058d03c8c0197bd09b39fba9ff6af9f1baaaa4c9690d15ebb64",
-        "size": 29263433,
-        "source": "components/google-cloud-sdk-anthos-auth-darwin-arm-20260130130055.tar.gz",
+        "checksum": "08fe1cb538e2102fc7e51620147883fa60d4fd674be618a9ab464ce9d50b1295",
+        "contents_checksum": "d5ba794be2445e5d032ff854fe73b0810bb5eb3d323f791911c9d30130f49406",
+        "size": 14919364,
+        "source": "components/google-cloud-sdk-anthos-auth-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -91,16 +91,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "610351ef1aca9d5c9f656e31427ada47347c0f6898cf59edd6b3c92f3ca15321",
-        "contents_checksum": "b3b03fa269cad88fd9fe4890b0b7fa83acf2d4f0d1640d57ca50bcce8e39d24d",
-        "size": 32060936,
-        "source": "components/google-cloud-sdk-anthos-auth-darwin-x86_64-20260130130055.tar.gz",
+        "checksum": "a0b2c166a915df1259afe2aeb41da49f0545121cfdc0c2e8f8080a0d0eecbf02",
+        "contents_checksum": "1dbad894ca66566d56e75090f23d59b2ce9a72033f2b31c0585afa9d96d5c531",
+        "size": 16054287,
+        "source": "components/google-cloud-sdk-anthos-auth-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -125,16 +125,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "0679d7a92832613d617d019dc74d2f8823612f47e5a3f54fb842d26242050883",
-        "contents_checksum": "e4a1184801fa4ae0dfb92958a6a16c5c4f30fff89820aee37efdb1c4876c4b23",
-        "size": 25653603,
-        "source": "components/google-cloud-sdk-anthos-auth-linux-arm-20260130130055.tar.gz",
+        "checksum": "d4c83d875abbcdf8e1710c167d9cd4c8fbc759ba854f28b28e114873213ddb0d",
+        "contents_checksum": "aeb6b98696d244e4efb7560046b5a6138f256ec547f5a5a2908c894ab8cebb4b",
+        "size": 25665554,
+        "source": "components/google-cloud-sdk-anthos-auth-linux-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -159,16 +159,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "4101e1b94b6f4545d8088ceddb98b34aa7962e1722f6521bdfde4d27501cd6e6",
-        "contents_checksum": "e7d0afe452ee39653b07cf40f8440bcb4ede745a604cfe14f550d707f70ebf1f",
-        "size": 28262679,
-        "source": "components/google-cloud-sdk-anthos-auth-linux-x86_64-20260130130055.tar.gz",
+        "checksum": "16227639ab81c50e7454f858e455d202eb5ef9d9ed031115d8e5facb693a0bf5",
+        "contents_checksum": "5987635ce8271b701c7e1de8698546f2afa7da47148b133c4a39d9c2b489ff04",
+        "size": 28014535,
+        "source": "components/google-cloud-sdk-anthos-auth-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -193,16 +193,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "254e801ab855cd408852801cdc722ec9ad55d406fe737843b149173d4b572f22",
-        "contents_checksum": "6008ce92cd1c29c0724936ce1d60a50e8c81203e3c1da816318109da28e28038",
-        "size": 28645413,
-        "source": "components/google-cloud-sdk-anthos-auth-windows-x86_64-20260130130055.tar.gz",
+        "checksum": "12d04bc2989a77ff54184ad7f66b1dc6195b993296693984d58fea343ccc7fec",
+        "contents_checksum": "75760349be6797c76718bba5e57017373840222a4979d13ef22a35b2358907ee",
+        "size": 28350489,
+        "source": "components/google-cloud-sdk-anthos-auth-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -227,8 +227,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
@@ -921,7 +921,7 @@
         "checksum": "0034138f7ee8d13690dae0a1443a09ecbdae1e45497360c14dabd2c57a79c8a2",
         "contents_checksum": "eee82cd34806ce26487960b9cf1705786ccf975d34390b179f7b89307dc51044",
         "size": 758,
-        "source": "components/google-cloud-sdk-beta-20261030071842.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -939,8 +939,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "2026.10.30"
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
       }
     },
     {
@@ -983,10 +983,10 @@
     },
     {
       "data": {
-        "checksum": "52fd214240997795c64c028ba9ae50de488f89a3b94a6e6926f89d6397cd1116",
-        "contents_checksum": "a956e48fdbfa2ad337e73877926de5eeca4e664e91ed5feadd3aa62b6e10ac9b",
-        "size": 8823697,
-        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20261016073856.tar.gz",
+        "checksum": "1a081450db05e92e83118baa97b098af9b3aa3d0edaf004dc844e63e040f2b08",
+        "contents_checksum": "1324a7b5b3d07c5631299f833afda5fad4cb0a4d61d602f926f3a64fc49e7e3c",
+        "size": 8819013,
+        "source": "components/google-cloud-sdk-bigtable-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1012,16 +1012,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "39f8d865f1e02704590d8b97a8db057f484f577d6a66c86709d309d07b991ce3",
-        "contents_checksum": "bd149c12b3846818eacf6d0f69f81f53da0dec5c36c55053c381eecefe974a10",
-        "size": 9330787,
-        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20261016073856.tar.gz",
+        "checksum": "b705972a10196c375e44226a14016cce0e5b2a0a287243b30f587ea4c3d357fd",
+        "contents_checksum": "f1d35e0a365fc2affce369653b7529ee2290ec1cf20294ade20bcea62fcd8890",
+        "size": 9326054,
+        "source": "components/google-cloud-sdk-bigtable-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1047,16 +1047,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "1289cc50d978295f749966d41c4c6eea99f7c18a06ac9bb6dca1330d06a25058",
-        "contents_checksum": "67a859daa71c652b48ea908b6d8ad6d2fd70f7b0c76000254b60112c3f89de64",
-        "size": 8291677,
-        "source": "components/google-cloud-sdk-bigtable-linux-arm-20261016073856.tar.gz",
+        "checksum": "1878907510d464e1fde206e5acdb94d3376cb6906ffe88b824f99de96222e2a0",
+        "contents_checksum": "838de799e32308dc87693c24ca19c7687eb9c7015b33c0705c4aa214676669bc",
+        "size": 8296699,
+        "source": "components/google-cloud-sdk-bigtable-linux-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1082,16 +1082,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "1a04d8041ffae04e2e57af18105d3c119f314a1ea0b4241b1d2849cf91dfe232",
-        "contents_checksum": "b68480b4f938596409ef354bcc46cb39a2db0b81356eabd4cf379085ca93cd27",
-        "size": 8762418,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86-20261016073856.tar.gz",
+        "checksum": "05375fd18c8bcfdd824110c85a94fa758beaa2985903986850d851e50f5f2102",
+        "contents_checksum": "f996c844d8f03f0a89ccab1750f45325f186f75cfdba17ae702ecacd02e732bb",
+        "size": 8769501,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1117,16 +1117,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "04c551c3f54b71fd4cdb21db94ce506019f3a2fb5d0955b101ee0997d91afd69",
-        "contents_checksum": "5fe53c9b4833fbe08b236161155d1eaccdded5a9dde60dcf7334689410d39402",
-        "size": 8973274,
-        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20261016073856.tar.gz",
+        "checksum": "8ff15c1ca6bf4a0a325a523a6bf65e992b796840cf5e71444970616f3ec4a51f",
+        "contents_checksum": "ecd7370f7a251aa7399c896002599ffffc1a754ae9d397a3e45dd6d1d6083cf6",
+        "size": 8975358,
+        "source": "components/google-cloud-sdk-bigtable-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1152,16 +1152,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "f2088f701af1d439c5f2bc81d357dc6c737359055d15a3b67b663a2ddff8da13",
-        "contents_checksum": "059fbdf05a8fea64294598cb9b7b98fc3747a94e5880fd3bc80328165505ca74",
-        "size": 8989929,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86-20261016073856.tar.gz",
+        "checksum": "cdfb047fd44231e3b58f0db5944cfccf1744537562388cca2f6d3c000f7cd406",
+        "contents_checksum": "171d0633628b6ed7e723ce4da40fc776293c04bf5acca8de89c392a5c21885cf",
+        "size": 8990473,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1187,16 +1187,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "96720c530380a608d911efc018b62ab2aa87bb2795630fa7571b642046d37c2b",
-        "contents_checksum": "68201141f5d7e8c2515fe0815ce3e5227345dd7f98ce59c5e19706ca158dd56b",
-        "size": 9135786,
-        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20261016073856.tar.gz",
+        "checksum": "af68d4d01e5e2f97f937fe76928f921578ad96ae9bee6f0a51ed8fe057b3db98",
+        "contents_checksum": "8aa129d8a67a1b521ff6550a04f3f0defdd3f5b7a2c26d979025e01afa6af4e1",
+        "size": 9134131,
+        "source": "components/google-cloud-sdk-bigtable-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1222,16 +1222,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
+        "build_number": 20261106082013,
         "version_string": ""
       }
     },
     {
       "data": {
-        "checksum": "d5ccc1f3ae4173b02c043e901985b734e08bd86b8a639f77f7ddc6c043208539",
-        "contents_checksum": "82c275e7ee25ff15eeaa0722fc5e789606b7d51ea35b3cea8b639bb080be2763",
-        "size": 2267702,
-        "source": "components/google-cloud-sdk-bq-20261022194556.tar.gz",
+        "checksum": "a156ad7f5d295b22fd96f50fa91232a0ae1fc088e219a969dcb5ef02c5b3ed64",
+        "contents_checksum": "461ff896619e8ddce9e9feb777f72ec7eb65c727aab445e96ef2cd64c9a4c141",
+        "size": 2261669,
+        "source": "components/google-cloud-sdk-bq-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1251,8 +1251,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "2.1.41"
+        "build_number": 20261106082013,
+        "version_string": "2.1.42"
       }
     },
     {
@@ -1324,10 +1324,10 @@
     },
     {
       "data": {
-        "checksum": "4be4c5e75dc95730a0e262a7e9db36c9b1eedf178e2ad146b7e2345642b6cb79",
-        "contents_checksum": "a7d12bad5a2bd8bea58de1bf69691c021b4bbd86146d51179817f704be396139",
-        "size": 251195945,
-        "source": "components/google-cloud-sdk-bqms-20261026202537.tar.gz",
+        "checksum": "7b5fafe0a35adc2990c828dd6509b2711d13ca2f4545734a1830fb0583f1ecdd",
+        "contents_checksum": "41ad9056a99633087d22c5944d099e4fa424348baf1a7d30d95790e34be110d5",
+        "size": 253834009,
+        "source": "components/google-cloud-sdk-bqms-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1347,8 +1347,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "0.2.10"
+        "build_number": 20261106082013,
+        "version_string": "0.2.19"
       }
     },
     {
@@ -1452,15 +1452,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.25.7"
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "8cb40cdfa32164df0f28be2ed426b1b6b28c76c0aa57267f84ca22b28ac2d10a",
-        "contents_checksum": "9ef8b43a8f3a6cf016ac2b3e870ac0146cb029b7c35a2e6d62d2407188792d0a",
-        "size": 22935219,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20261026202537.tar.gz",
+        "checksum": "c1d2a9dd95ee0d92383bbf9bfcee0f4cd18509c0ba28279546b5ee8f221bd520",
+        "contents_checksum": "06077723c8e695ec546dc02b0038d3fe6c212d7a204b4e3a7aa215c6df5158ec",
+        "size": 23029811,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1485,16 +1485,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "80ec77ae140c34b0f91e3ed4c0d5bf769259b9e154b1f3545552d9a962647514",
-        "contents_checksum": "d07c2df40519e5a00bd6da1cd03f99c80e9689eed25bf6b62428a093cfe9ac0c",
-        "size": 24190337,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20261026202537.tar.gz",
+        "checksum": "324b506d902d06495f554c3d1756ed61c6c6d3a839df26032a1be6c23d3de470",
+        "contents_checksum": "0b77bc426d9ea9a0cabae89ad032c75145574944ee2f9c3fc48f01efc387c35b",
+        "size": 24303484,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1519,16 +1519,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "5bc370b1f65fcccf9ae4e0e85095abc1f0c778cff99d77e1426d7b765d3bafd0",
-        "contents_checksum": "8088c4c5cab8628ce0522ff7b0b07598540ee66e866b119a81917c09ddef2fee",
-        "size": 21252063,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20261026202537.tar.gz",
+        "checksum": "f1fc18f2d74a186cf930414ac91df380dd8369ceaf7bdceeac1407c75b5380d9",
+        "contents_checksum": "e784524de5612e0d8566d1baa2e1117b11987f38c45abdd2644d000723db16e8",
+        "size": 21331793,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1553,16 +1553,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "b479f94320eb2fb66185ccc830f1ac043ec343e7098ad659479643e81b49819d",
-        "contents_checksum": "9526c4e17e70345fefb719ded2c255a6590e0ac636c81bc8d7e25fd2201f3b68",
-        "size": 21956701,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20261026202537.tar.gz",
+        "checksum": "b4e5bff3a2b960285f3b9f5e0347af1516e4a030842901979b1bc259077b5db1",
+        "contents_checksum": "c83859391e2bc9d9f6bd4e23418cdbdad03da744dc21a8ceec16ac9d2bd07ce6",
+        "size": 22044293,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1587,16 +1587,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "11ddae3e3c2b54a69fbce8087fb650dcf00d57722824b1aed079b93ce65ad23e",
-        "contents_checksum": "0b9c0f1ce98312a84f9f998867e62fdba119165d6b53a375a2c6ea2e1a3c6c1d",
-        "size": 23000244,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20261026202537.tar.gz",
+        "checksum": "890ec3b6dc3e1bfc32a8dc6552e0449c00d88760b3a28e883dfb065948b32bbb",
+        "contents_checksum": "5b2f84208a70d97b8df69f8fab93efed2ca3fd782b9f93257061ca59dc7918f9",
+        "size": 23091037,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1621,16 +1621,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "52a4229da1dc42b5e9fcee193cde72571e5d4d411ae0f03b41e0bf7b779df8d0",
-        "contents_checksum": "987fdf74b94c7b7a9edfa12157399fe5c98467e34aa54f2e325e88f6986ddec4",
-        "size": 22488814,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20261026202537.tar.gz",
+        "checksum": "bb118e9efb27437150d4afd2da30d8af5bdb549e2201d8843f688e9e7c7fea89",
+        "contents_checksum": "ac575d5be98862673378d2ac7a2a375a20506a4e0ef360c93ab924fe3e9e6147",
+        "size": 22575449,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1655,16 +1655,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
       "data": {
-        "checksum": "44574f7dfbaee93d723c77b6e41209e039c45e5dedc1a5e62571c2ee69f78c9a",
-        "contents_checksum": "0d208bab88eb75c4e070123a578eac448a3fb64f851808abc667477379137161",
-        "size": 23263637,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20261026202537.tar.gz",
+        "checksum": "0ad6e5c4757f1c60fcd4315a4e1cee9222f454488cee9798f8015c1f22e8652b",
+        "contents_checksum": "00bac8fc2dc81f31f4bc528bc34253dc15bbafee9aedef1e99eb79943ac24cd3",
+        "size": 23353736,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1689,8 +1689,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261026202537,
-        "version_string": "1.25.7"
+        "build_number": 20261106082013,
+        "version_string": "1.25.9"
       }
     },
     {
@@ -2320,15 +2320,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "145.0"
+        "version_string": "1.160.0"
       }
     },
     {
       "data": {
-        "checksum": "8801dc14282d51a91d73d74d0b4113cc3ac2ac88a361ba3919d54f1f00372ab0",
-        "contents_checksum": "b03b48feb144018f4e6da74bba916acd97b9a199dc0ade3f0637af8ca2b6dc86",
-        "size": 147047036,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20260309182415.tar.gz",
+        "checksum": "cc3cf03265c787a99a017ab3807fd65a5238ff876a0efa2666772f423523d137",
+        "contents_checksum": "cea0b75383abfc4d1f12c013cb2fca0330a91e0728102685fe08792417aee58c",
+        "size": 200240408,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2353,16 +2353,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "145.0"
+        "build_number": 20261106082013,
+        "version_string": "1.160.0"
       }
     },
     {
       "data": {
-        "checksum": "065e851fc272d5b92a5b1cc3720b329751380d34b7b3db9661d510858aaafa32",
-        "contents_checksum": "2d225168ca6680e4d8d89e1d8304c6841c9d431b091dd23df3ffc1de13163ef7",
-        "size": 153143540,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20260309182415.tar.gz",
+        "checksum": "1c1fa4a6ad3ed8afbade4ff41ac0a3fd8c514ac120d8477b9723a24ec1f7a480",
+        "contents_checksum": "14079afbd7df593ee305dd679ddc3337225fca3ba3a5d9111c1c03f9435963f3",
+        "size": 209648869,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2387,16 +2387,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "145.0"
+        "build_number": 20261106082013,
+        "version_string": "1.160.0"
       }
     },
     {
       "data": {
-        "checksum": "cb3ce9a7d03bef85f1fea8f9115c7202eaf2e9e00c2f9f6b8aa4f4c8364c2566",
-        "contents_checksum": "961cf6ac3944ec5522ddbcf006e00c649d32df03967124844b0e0a1781bcd66a",
-        "size": 141183667,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20260309182415.tar.gz",
+        "checksum": "297a51d78d6d283fa3ca5a0ae53b518e5a145ad7bd1c19298ced04ca79b9cf30",
+        "contents_checksum": "5820f859509fea7e6d8fbd11cea8f75505259dd7fb351d9cc994ad6cc23ed6a4",
+        "size": 180930927,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2421,16 +2421,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "145.0"
+        "build_number": 20261106082013,
+        "version_string": "1.160.0"
       }
     },
     {
       "data": {
-        "checksum": "15275a5bb76f2e438491e56a88c138e62f0a2ef8e5d251d3f47660653bb18838",
-        "contents_checksum": "753523356b41406e981149adbbc26a6886b2d8adde5ed6845c2cabf796a6242d",
-        "size": 149686684,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20260309182415.tar.gz",
+        "checksum": "2a2031d5d4ad76582c56b855095a4f18ee65dc8c43d56a77161ce9718af7f068",
+        "contents_checksum": "c2214eed8ddd92b3f4a1b4b134bcf4b09b5bf1c3de032c626d9bca7bd47a567a",
+        "size": 193924045,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2455,16 +2455,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "145.0"
+        "build_number": 20261106082013,
+        "version_string": "1.160.0"
       }
     },
     {
       "data": {
-        "checksum": "2b535ca533cd729b9eab3efc6655a0cdf9d71a86cfd2cda4d4732a7105d93c1d",
-        "contents_checksum": "f81535c1882d637a5900c5367da18129a21c5a3f5f1bce16bd81cd1e46b36e6c",
-        "size": 150743379,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20260309182415.tar.gz",
+        "checksum": "7d328464bd617dd7fa1fa5269a3b772d4e2d787534224a145f7c2c3915d6dc10",
+        "contents_checksum": "c8f5b9c55ba20fedf0aed593c24283476521e938b0eaba8fb10cccae5d82fea9",
+        "size": 195269491,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2489,16 +2489,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260309182415,
-        "version_string": "145.0"
+        "build_number": 20261106082013,
+        "version_string": "1.160.0"
       }
     },
     {
       "data": {
-        "checksum": "2de2eb7c365cbeaa2410e92d1080234957b662458229d45af5371a5853d671e1",
-        "contents_checksum": "b5a73e801ebd88b8b8fd3caf05df464cfd58eb5bcc5d08b7050ed5c4bd135913",
-        "size": 30529491,
-        "source": "components/google-cloud-sdk-core-20261030071842.tar.gz",
+        "checksum": "2a6431ab49e659ab93e412815f459c4ea2ff485ba9aa6d190818f703967976d3",
+        "contents_checksum": "806dacf403249451fb5216b2b2ea09ccf8bdac8a1752466c6e5350f8ad2fae06",
+        "size": 30620337,
+        "source": "components/google-cloud-sdk-core-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2519,8 +2519,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "2026.10.30"
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
       }
     },
     {
@@ -2827,15 +2827,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.3.24"
+        "version_string": "0.3.25"
       }
     },
     {
       "data": {
-        "checksum": "a7e0f504257d4cd29610d182aea385e4f7cbeacc67c7d678b6b0c53c560f6031",
-        "contents_checksum": "f71c29e40ff6c63b110752caa5016c5e0fa18fbd30cff8a6f27f4849a6ba00e7",
-        "size": 12812835,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20261022194556.tar.gz",
+        "checksum": "8cd70e8c053a6f1be40b487d16857c9196c81f4d917978f1e9d70cc086200420",
+        "contents_checksum": "83a327ac0562c3c350939f0d772643e892a597d433a3d82ed2b3dea6e0cd9e75",
+        "size": 12815017,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2860,16 +2860,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "0.3.24"
+        "build_number": 20261106082013,
+        "version_string": "0.3.25"
       }
     },
     {
       "data": {
-        "checksum": "59122d499ac1e2c0e341415848d9c5047fee106a74c94d420f3ad02d7a0d5ce8",
-        "contents_checksum": "36b87393f42ecb28b016f5557168e147af4ce8784d337c21870578aa0d5fc1c0",
-        "size": 14010157,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20261022194556.tar.gz",
+        "checksum": "5b563debe40bfc57dd4c64e320d80b2c1ed469b46dfd8c66e00b6e4095691846",
+        "contents_checksum": "e690bfaf2f385075e477dcc8bd6501825ff78933652029e1c8f5851fb2f429bf",
+        "size": 14014742,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2894,16 +2894,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "0.3.24"
+        "build_number": 20261106082013,
+        "version_string": "0.3.25"
       }
     },
     {
       "data": {
-        "checksum": "187c3c05e1dfc4a8f560dde086cde876d0483529fec791452886bebb021bc75e",
-        "contents_checksum": "6869a0bc4df5251fbfea3a0d8758fcbe8e6478d6f3a21d853769deacb8432c5d",
-        "size": 15028419,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20261022194556.tar.gz",
+        "checksum": "843e1f09f1257354276976ed2baa1eead2fd61f485b0c9e059c3a86daca5ce48",
+        "contents_checksum": "0b326e4019ec23c39724fdcf22cc96b2265a71bb16175a968e32f0d6ff31e1cc",
+        "size": 15032028,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2928,16 +2928,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "0.3.24"
+        "build_number": 20261106082013,
+        "version_string": "0.3.25"
       }
     },
     {
       "data": {
-        "checksum": "8a6c3df44924cc02b15c78a801020b134d2c6bd6328189d5e6694cd487d64052",
-        "contents_checksum": "70a4f9570b6f03b6714b89b9a51c633fc9b7f7f8a220bb010a6e9a496a039e53",
-        "size": 13395390,
-        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20261022194556.tar.gz",
+        "checksum": "0d3c4f23e646832b23105b3ff4c4ad8a380b758cd6fc220c637a6cf5a78a03a3",
+        "contents_checksum": "62acbd6edf8ec95114f01fc31e9466a1dd86866478cf44318aa725516beb018c",
+        "size": 13398536,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2962,8 +2962,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261022194556,
-        "version_string": "0.3.24"
+        "build_number": 20261106082013,
+        "version_string": "0.3.25"
       }
     },
     {
@@ -2971,6 +2971,7 @@
         "core",
         "gcloud-darwin-arm",
         "gcloud-darwin-x86_64",
+        "gcloud-linux-arm",
         "gcloud-linux-x86_64",
         "gcloud-windows-x86_64"
       ],
@@ -3347,10 +3348,10 @@
     },
     {
       "data": {
-        "checksum": "cf73aa27751a2dcd7c749d78246c4c125122d7b4eb81e7b5c56ec000366119ee",
-        "contents_checksum": "2fd36b9216c296d3764a3ef785addd00be78dc8de3b75a5586bccc545ec26075",
-        "size": 7371513,
-        "source": "components/google-cloud-sdk-gcloud-deps-20261030071842.tar.gz",
+        "checksum": "da085036b39328aedcf43423e29676f40a7743c593f7165d1e5d7bc0e56d2b69",
+        "contents_checksum": "ead3dafc49416ff1cf7f6b42fe2a6068c2eff3c5985ff3e9a73aaccb5855c638",
+        "size": 7387484,
+        "source": "components/google-cloud-sdk-gcloud-deps-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3375,8 +3376,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "2026.10.30"
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
       }
     },
     {
@@ -3654,10 +3655,10 @@
     },
     {
       "data": {
-        "checksum": "853ebda3a82d69514d72b48b4bcdc9929aecbc43aae3112f118c823718f957e0",
-        "contents_checksum": "8434a32a075a7fe81ebc696075fc662870d7a79416e55ac1b76abdea8334ec53",
-        "size": 14463300,
-        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261030071842.tar.gz",
+        "checksum": "fe43f7b5f8591136488c67452f8d0384a16e3de17f2edfad9d2cfa85f7811b76",
+        "contents_checksum": "4de17ee72f6f2637080a4e6790425f7bccea44bc53b46e52833b3705a4e4dd44",
+        "size": 14490685,
+        "source": "components/google-cloud-sdk-gcloud-go-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3683,10 +3684,45 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
+        "build_number": 20261106082013,
         "version_string": "0.1.0"
       }
     },
+    {
+      "data": {
+        "checksum": "b84e421b266f75011e3c7413b6b1febf3b4ca97a9113392bc5a3830e825bb56f",
+        "contents_checksum": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
+        "size": 96,
+        "source": "components/google-cloud-sdk-gcloud-linux-arm-20261106082013.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "core",
+        "gcloud"
+      ],
+      "details": {
+        "description": "Default set of gcloud commands.",
+        "display_name": "Default set of gcloud commands (Platform Specific)"
+      },
+      "gdu_only": false,
+      "id": "gcloud-linux-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
+      }
+    },
     {
       "data": {
         "checksum": "039f0afb4c03c568fbf44064bf9b05d6995f16a480f8857a425272f4d7f0cc20",
@@ -4298,10 +4334,10 @@
     },
     {
       "data": {
-        "checksum": "47193b95cd41f76f42c6bc6d96722b3a927545535c7fd888ccbe7b074e726a3e",
-        "contents_checksum": "5ce3c05efe79403e4e740b22e001492a175d712663971f30e565bba4e1e06268",
-        "size": 38680,
-        "source": "components/google-cloud-sdk-kubectl-20260424041539.tar.gz",
+        "checksum": "6cb7059ac47f284faad52ae0de36b3cd4464bb538462ab5a5b1f9f916cf72934",
+        "contents_checksum": "e457e8a219a262ba2d297517fb9eb40f91f22dfc1666857dbc729e21e49f2c6c",
+        "size": 38841,
+        "source": "components/google-cloud-sdk-kubectl-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4326,16 +4362,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20260424041539,
-        "version_string": "1.35.3"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
       "data": {
-        "checksum": "e05bb8be693f350d66e37de854427f95bd719a2e722903f8e90978fade6b30d8",
-        "contents_checksum": "c5e0e2dba14c4636d7956cae86606e81a27e54f5722f26dd851b9da7bc7587b3",
-        "size": 131721572,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20261016073856.tar.gz",
+        "checksum": "23168778b163dcf4d883f449d8516b97659268ad6362877864d1b31e28950be7",
+        "contents_checksum": "5aa59dcfa2e1753e6cedd24b78db3e8a720f0a8b8153df53eec82612c7cc91dd",
+        "size": 115745244,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4361,16 +4397,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
       "data": {
-        "checksum": "2b63cbc5b986f13b3b1e935213db5b8d2cbc593398d57762186c0e52de9c43c7",
-        "contents_checksum": "a69d30969dc9f4c30081d1bcc582cb56a0d71503b3085c343a1c5c6ec1575531",
-        "size": 143927903,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20261016073856.tar.gz",
+        "checksum": "d23e44c6ea8dcba1ce305c4416c2bbd657d5f87395b7d3ec2032121ac8f03a98",
+        "contents_checksum": "bbf966e42a295260fe5007b1dde0dbb89856acc5b01f7cc3a42ca29b85b6a27b",
+        "size": 127011478,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4396,16 +4432,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
       "data": {
-        "checksum": "9cc359b10ab5dc1e82805e5674bafc63121df23ef27f396686101db8969c8950",
-        "contents_checksum": "72c4d75a3a6ee1b47a9496029530f1b5ef299bce6fd2486d7262c08a08826fb3",
-        "size": 125348998,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20261016073856.tar.gz",
+        "checksum": "8cdacd7dc8f6f230af9df0118741fd7115b0cef227882f9dc028d215464a17f7",
+        "contents_checksum": "59291fc4993bb4ecb7cacaa40ccf59218bf7f14089f47ff566001bbfbc567f99",
+        "size": 110047196,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4431,16 +4467,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
       "data": {
-        "checksum": "9c94226a84ce20105f19baa2994421d189c17b3ed4a2a74054ed2a23ebb3a322",
-        "contents_checksum": "2b78ac40bb442335d99c5ea43e26d90ecdea080b897f38df11a86c5ad42c3f5c",
-        "size": 131657055,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20261016073856.tar.gz",
+        "checksum": "265e797e9fdecc50ce94d3f5be8bce634e9eeb342944f42537ac665cb8e546b2",
+        "contents_checksum": "63ecc6599a496fa81f6d3b14784c042c1d4fd95769bd014178157ff5f3e685c6",
+        "size": 116201011,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4466,16 +4502,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
       "data": {
-        "checksum": "f4b90a395e6652a36fe8e24dc4e53445d578afbcee110e4aaa215f04f83b9c88",
-        "contents_checksum": "d201f8e964e49c2d1c6bbfc43d2cd0f575f4cd53b078c7c29a857650838050bf",
-        "size": 141164341,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20261016073856.tar.gz",
+        "checksum": "dba8d982c6ad0476bbbae999500965cd8600bd4cb2a0bce750197ce9a8c2adaa",
+        "contents_checksum": "a5a2930f31ccb3d9bb459770f4db3dc32e9ff353048452aeae836b5bcf6792d6",
+        "size": 124407966,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4501,8 +4537,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
@@ -4536,15 +4572,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.2"
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "dd0dd881d2f99b7b92b24a1d9d0d5a8f701b3ff1000b251c4ce7fd316ad58608",
-        "contents_checksum": "d72eeb2ff61c2e007a124155c5694b76a39eeb94fa30b0dad98deced1c9a490d",
-        "size": 29263476,
-        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-arm-20260130130055.tar.gz",
+        "checksum": "16314d441eee9bfb82d6d0310d62b6d79fbeebc148475647322a6757da96b613",
+        "contents_checksum": "47db05e1de1f2a6cb3d1194e6579844a43bbc1e80e7facd4ad073e6da3c7f041",
+        "size": 14919406,
+        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4569,16 +4605,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "e4da659edbc500429117fce929be76fea86ed6b267ecc011a648f56bc46557bd",
-        "contents_checksum": "e6c603786f739ad75bac78c7cf3138e94aaf962e4be7b1b02e626d0c1e0cc796",
-        "size": 32060952,
-        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-x86_64-20260130130055.tar.gz",
+        "checksum": "9ce5a915b966d9e654cb6b7192fac59e5117f7eb96db88b62e4ad0e09fa2cd73",
+        "contents_checksum": "08d8b9a4eeb465503b4d972fc7cc77d3c12632bcce88440ef2a2f403701ab547",
+        "size": 16054350,
+        "source": "components/google-cloud-sdk-kubectl-oidc-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4603,16 +4639,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "a5ae01029887f2ae6dc44e552248f9e783f6812b837726b941778be29f7f48ca",
-        "contents_checksum": "482992cd9f4c2c9be7d7d1510ab472d4e1aa24b012e44f640669597e7766c7d4",
-        "size": 25653642,
-        "source": "components/google-cloud-sdk-kubectl-oidc-linux-arm-20260130130055.tar.gz",
+        "checksum": "789a3132df9cee7af82bcfe132dbad8db8983825917daa18588c9060f22956a7",
+        "contents_checksum": "b8cf477d3a990dacd812b112f5882e02196d0322f5a995b65c8679f01d7b1f1d",
+        "size": 25665591,
+        "source": "components/google-cloud-sdk-kubectl-oidc-linux-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4637,16 +4673,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "a8eaaf1033f57e3ccebf30ad966e5dc6f2ae7a7e35fc9f3578b45dd45459d48a",
-        "contents_checksum": "795c9f62b43714b86fdc6766495caba44332cf8253b0b71d0e2e5f385b3c04ae",
-        "size": 28262695,
-        "source": "components/google-cloud-sdk-kubectl-oidc-linux-x86_64-20260130130055.tar.gz",
+        "checksum": "00630683254a23f382f896b5f767228c7ad4a9b9f6431c57be87259211a2e2ae",
+        "contents_checksum": "865b24ac019fcefd413a53ba3df03fd0cd7318b1744e15886d29e4ecaa9a5432",
+        "size": 28014591,
+        "source": "components/google-cloud-sdk-kubectl-oidc-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4671,16 +4707,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "08a4227e2a4dfe5b2705ee13b373fcf60aeb4d7dadd41a0369e6f0bf74cb42e4",
-        "contents_checksum": "1ae49f76894d3e0a58928547123e2eed1bdb4e4020bb940a1af6dbcd2b7c9500",
-        "size": 28645446,
-        "source": "components/google-cloud-sdk-kubectl-oidc-windows-x86_64-20260130130055.tar.gz",
+        "checksum": "04d0027f9b1badca02d668d63a69fa79e62efdb3a6402b06bfcc8ad23675ae1c",
+        "contents_checksum": "c5313d4a66e4dcd4d3c8f7609d27cfe8ad0175b406ca8bb61c01cd3faed65911",
+        "size": 28350512,
+        "source": "components/google-cloud-sdk-kubectl-oidc-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4705,16 +4741,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20260130130055,
-        "version_string": "1.5.2"
+        "build_number": 20261106082013,
+        "version_string": "1.5.3"
       }
     },
     {
       "data": {
-        "checksum": "f7bd4579fc408a69cad0aa378c4586207a7e09be95af8baec201407924c5391c",
-        "contents_checksum": "adf27ca9988e0b6391b15f2ef448a05487c77f4ed1b334a35103f09bb392eda7",
-        "size": 138454407,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20261016073856.tar.gz",
+        "checksum": "f9070afb01ef43f58a9c1744345eb83174628ecf2893d0dc1b38560e0d160e80",
+        "contents_checksum": "822fe014fc3040cbacfd59b2f592cb6104223df6dd347f3108ff43486176a444",
+        "size": 122445822,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4742,16 +4778,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
       "data": {
-        "checksum": "1960cc7b68e1497758c511409762f2633e05802ac714e7ce4cbd1e6513a90476",
-        "contents_checksum": "739977b9980295fb8ca59fe4cdecaecc798448de53d9cc1971b7307312fac66e",
-        "size": 144908998,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20261016073856.tar.gz",
+        "checksum": "5f79ad4a95b42d073cb160c43450a2e42d3bb6c72de9f311b35a44b2e2c8d75d",
+        "contents_checksum": "6ce8affb92c1c58faeb7b2c7b846b8b282a1ef6e8f6c75d9c42a09f64a8af21c",
+        "size": 127725636,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4779,8 +4815,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "1.35.9"
+        "build_number": 20261106082013,
+        "version_string": "1.36.6"
       }
     },
     {
@@ -5385,15 +5421,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.25.1-rc.2"
+        "version_string": "1.25.2-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "86ae6990e28d6bff95d5cdc4bf6b37fbcaa3f6be2bd58d54554b34184cb0658d",
-        "contents_checksum": "b4585a7ff35db0ce18c8ee143ab9a2ad8278a285cfebfdccf0cb099b08d96175",
-        "size": 37366728,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20261009074343.tar.gz",
+        "checksum": "575b73677adf56a4ff49d16cce158c2516bed1205bb01f31f91f5ef2da531670",
+        "contents_checksum": "189b8f135485f4003b8af3a55c175b1a6a80afbd1068265fbc66301530798fda",
+        "size": 37363940,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5418,16 +5454,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261009074343,
-        "version_string": "1.25.1-rc.2"
+        "build_number": 20261106082013,
+        "version_string": "1.25.2-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "c2fab66f9ee53223da66f44fcc055b9789804af7c8502939d002ef973a0d0f8f",
-        "contents_checksum": "9548fb9e1e24524c39397f61a2640083032e4076c5fa17a4d132384adea4d4ec",
-        "size": 35238591,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20261009074343.tar.gz",
+        "checksum": "42429e34cd8ea34f0d8eb7667cde28e6a37b0941a0c888b2d13acd9e6380f7bd",
+        "contents_checksum": "e7e14fb782def1a9357486b8c5261fad62dc84516844ad53891f7bd9d61a7d05",
+        "size": 35240051,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5452,8 +5488,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261009074343,
-        "version_string": "1.25.1-rc.2"
+        "build_number": 20261106082013,
+        "version_string": "1.25.2-rc.2"
       }
     },
     {
@@ -5685,7 +5721,7 @@
         "checksum": "f135e5f6dd331d28f3ebf299208dbe1993838ad4f2d9d87cbde365a6b760c66c",
         "contents_checksum": "c4caf1dd1ca46b5fb9d759606c18619ffaafff9315db4037ade8b3b628f6312b",
         "size": 782,
-        "source": "components/google-cloud-sdk-preview-20261030071842.tar.gz",
+        "source": "components/google-cloud-sdk-preview-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5703,16 +5739,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "2026.10.30"
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
       }
     },
     {
       "data": {
-        "checksum": "28f872a91407ff2a41e29fcf79567f9238322451ad4eb18fa541086ee9982fcf",
-        "contents_checksum": "915d8fc3c49be8562b018a7b9e7c9f11d932dac6b8e2eb729b9f4c230132c5a1",
-        "size": 53022061,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20261009074343.tar.gz",
+        "checksum": "f55bde05f616816e44da6e237e82cd41b6e43ba0c6cdca7c479179681ebe1168",
+        "contents_checksum": "e091913d3c6abab1abd09ceaba75ec18819c0cb732693c8b65f7fe329bd97abb",
+        "size": 53061741,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5730,8 +5766,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261009074343,
-        "version_string": "0.8.37"
+        "build_number": 20261106082013,
+        "version_string": "0.8.38"
       }
     },
     {
@@ -6550,15 +6586,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "4.0.7"
+        "version_string": "4.0.8"
       }
     },
     {
       "data": {
-        "checksum": "e51d267f62d04e69e27b3e41f16e8c2619423bc8444c7846105aee86649d2f36",
-        "contents_checksum": "4cc931842291144a1c833045b694654b9f4643e75799be0ff5ed4f4dd8a5828c",
-        "size": 50781557,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261016073856.tar.gz",
+        "checksum": "da3822c61efe3c546c4ac7514c0a46b431db514bb63cdfcae93aa0ba83f449a7",
+        "contents_checksum": "6a8adf7fcd7aad3689737328cd574179f1fc99ae672bc190fa54f21d56ffff71",
+        "size": 50795227,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-arm-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6583,16 +6619,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "4.0.7"
+        "build_number": 20261106082013,
+        "version_string": "4.0.8"
       }
     },
     {
       "data": {
-        "checksum": "154456e26f19eb74d510d7469d066136a4324f384d7c2d1284968012ed495d87",
-        "contents_checksum": "e12edc88213c6210eefd3dc970afe695d0d2bddd2ea2cb54c37922d22f6410aa",
-        "size": 54505513,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261016073856.tar.gz",
+        "checksum": "cd67d27802e0874b9913a785dc596656235df8a56df6095193a593a0d8a8db35",
+        "contents_checksum": "fe872d14f24f7c637bae5672820e4b08b05b2f37dc14667cbce8cdcb11bb0184",
+        "size": 54525050,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-darwin-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6617,16 +6653,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "4.0.7"
+        "build_number": 20261106082013,
+        "version_string": "4.0.8"
       }
     },
     {
       "data": {
-        "checksum": "90f2547868755da703fb9cff0694d4fac361a5af54a6c51ecfc4c7983c87dc50",
-        "contents_checksum": "751bb15d0e325c730bc059f52169d1a8d5f0d9afd2c2b90083e31832b3828daa",
-        "size": 29039809,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261016073856.tar.gz",
+        "checksum": "cf674e0d6c5c32137cca39996b63b11a9d5fe808f18a056bdf7468b24517d909",
+        "contents_checksum": "1c197e1d58070b5a4f9022d791b2e22a4047a6dcd476071e42a05321a21cb1e3",
+        "size": 29050052,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6651,16 +6687,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "4.0.7"
+        "build_number": 20261106082013,
+        "version_string": "4.0.8"
       }
     },
     {
       "data": {
-        "checksum": "f58a2158b582a73504cdd93563b72dff73860085b781a8e2e37b4409a999c898",
-        "contents_checksum": "f3c4f64216a6504ff2e3e3f8043507ab20a7be09dae18c87c39d07f2c6baed0d",
-        "size": 49335768,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261016073856.tar.gz",
+        "checksum": "934c4a0c03c1a30501cdd480378c356dc69b03dc38eb57b0f11c9c8325ba1a61",
+        "contents_checksum": "f76147992e08a942463618d0170fb579907af183502851ad503d2bf47f03c8d1",
+        "size": 49356574,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-windows-x86_64-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6685,8 +6721,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20261016073856,
-        "version_string": "4.0.7"
+        "build_number": 20261106082013,
+        "version_string": "4.0.8"
       }
     },
     {
@@ -6950,10 +6986,10 @@
     },
     {
       "data": {
-        "checksum": "e763013135c9fde94c55d392a4e6ddbc6e7a6ec6bd6f698a91a8a42dd740254a",
-        "contents_checksum": "05f4a326c44b13167f94ce8d10eee653f2ee58aec47416da985c732d97768da0",
-        "size": 137050913,
-        "source": "components/google-cloud-sdk-tests-20261030071842.tar.gz",
+        "checksum": "0bdabd8b523ba0683fa43c46abbf4d36b1e7bead19d5cc4b92b7ad13117145a4",
+        "contents_checksum": "ea62cd770e9d8cf72212b53cd4b90d4ae145a8ca4de38aafb5eed87b96c8e937",
+        "size": 135536983,
+        "source": "components/google-cloud-sdk-tests-20261106082013.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6971,8 +7007,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20261030071842,
-        "version_string": "2026.10.30"
+        "build_number": 20261106082013,
+        "version_string": "2026.11.06"
       }
     },
     {
@@ -7125,11 +7161,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20261030071842,
+  "revision": 20261106082013,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "592.0.0"
+  "version": "593.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index 4b4cc24ccf25..28812ead4b65 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,23 +1,23 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "592.0.0";
+  version = "593.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-linux-x86_64.tar.gz";
-      sha256 = "0307xq0c40jyfwcpvg6jajrkkxxbyfawriszkccjb6ib0wf3lyii";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-linux-x86_64.tar.gz";
+      sha256 = "0n3aa1656bqgdvzmkgklvm4si60g7cnqqd7vs31axpkdbl628vz3";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-linux-arm.tar.gz";
-      sha256 = "0wmcl59lgkkjhmcm694r6d8qr6nkj85s6k99n6b4qlzbgbpvpqfm";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-linux-arm.tar.gz";
+      sha256 = "1sfqp02xfb79h4s9fqfbkk9k63l7rc6c5hg7jixvc4vgj1p3b3f9";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-darwin-arm.tar.gz";
-      sha256 = "177zmnnjcw9q415c3m9wzd5py4rbkdz2jnbi8hf1zswb6127wsnh";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-darwin-arm.tar.gz";
+      sha256 = "1bxnlrcp9y2qdkdg0bssbzaj7c9vzw2523ldagallj915cmsmmki";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-592.0.0-linux-x86.tar.gz";
-      sha256 = "1fsxldjp1bcdw36wl5dsimjm4yd7cgbfy0lkdinj0jq76wpzzbwx";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-593.0.0-linux-x86.tar.gz";
+      sha256 = "1hlhm2yz7w6xr2l1cs48wxkd83jphi8b3z6gls2j9pdq97h3c242";
     };
   };
 }
