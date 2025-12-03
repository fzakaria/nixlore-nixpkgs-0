From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 537.0.0 -> 548.0.0
Date: Wed, 03 Dec 2025 10:44:37 +0000
Message-ID: <467440.patch.8c61f12343bb@nixpkgs.nixlore.dev>
In-Reply-To: <467440@nixpkgs.nixlore.dev>
References: <467440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467440/commits/8c61f12343bbba4c525b413e062f1c91e9d6499a
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../go/google-cloud-sdk/components.json       | 880 +++++++++---------
 pkgs/by-name/go/google-cloud-sdk/data.nix     |  22 +-
 2 files changed, 451 insertions(+), 451 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/components.json b/pkgs/by-name/go/google-cloud-sdk/components.json
index 3541c5d72d88..17293c8cd515 100644
--- a/pkgs/by-name/go/google-cloud-sdk/components.json
+++ b/pkgs/by-name/go/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20250829143545.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20251117224618.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -23,8 +23,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "2025.08.29"
+        "build_number": 20251117224618,
+        "version_string": "2025.11.17"
       }
     },
     {
@@ -1050,10 +1050,10 @@
     },
     {
       "data": {
-        "checksum": "46e54abbdd57d1571acd3101fac6040d897a2fffdd682e234db224acb014b6eb",
-        "contents_checksum": "08b1be7a13bbcb5284175730e0fe34a0eca687099eeb3d51d0eaf595b63fb363",
-        "size": 143701645,
-        "source": "components/google-cloud-sdk-app-engine-java-20250711193911.tar.gz",
+        "checksum": "55ad5ddca0be7c9e0d9f571894199e709c707b1613c3ec28618921a9ab9a4ad0",
+        "contents_checksum": "a15adb0ef2509f0a8e9f8f92ade2f4d16884efe7e5152b98fe243fec58784b46",
+        "size": 245073556,
+        "source": "components/google-cloud-sdk-app-engine-java-20251117224618.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1072,8 +1072,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250711193911,
-        "version_string": "2.0.38"
+        "build_number": 20251117224618,
+        "version_string": "3.0.2"
       }
     },
     {
@@ -1138,7 +1138,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20250829143545.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20251117224618.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1156,8 +1156,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "2025.08.29"
+        "build_number": 20251117224618,
+        "version_string": "2025.11.17"
       }
     },
     {
@@ -1481,10 +1481,10 @@
     },
     {
       "data": {
-        "checksum": "ddb27167afd5c4ed44db8492b6778ab982fb961089f816ca061c7b398aba1a46",
-        "contents_checksum": "37acbc41ff49a6f6cdd589b038c16cee5d02eb349af440c30284dd7f5533e920",
-        "size": 1856368,
-        "source": "components/google-cloud-sdk-bq-20250829143545.tar.gz",
+        "checksum": "76e66718dfcca1650a90391ca163f973c418a9ab006b49f7d5b69f997c32b1dc",
+        "contents_checksum": "424a17088dda3279e7dcd3c5b2b936e86c1a357daa6e831441e5480b11f035fe",
+        "size": 1911793,
+        "source": "components/google-cloud-sdk-bq-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1504,16 +1504,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "2.1.22"
+        "build_number": 20251024121634,
+        "version_string": "2.1.25"
       }
     },
     {
       "data": {
-        "checksum": "60d1fbaaa242cdb5a1720a64847e22f2b56e12203520baa7fb0c8267d9013f49",
-        "contents_checksum": "0a2bf62530849e8882a1cf4c7699078f44e1ca965c2dd9d90d18d3452d1d8d1b",
-        "size": 1935,
-        "source": "components/google-cloud-sdk-bq-nix-20250523104322.tar.gz",
+        "checksum": "119851c03302a7a253d076125a7b26c2c4a660001f350d3987a0a18ec1a25d5f",
+        "contents_checksum": "239d13b0bd2ce8c978287c3a07407946f459b829fda560a93665230e0b6f7338",
+        "size": 1932,
+        "source": "components/google-cloud-sdk-bq-nix-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1539,16 +1539,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "2.1.17"
+        "build_number": 20251031202127,
+        "version_string": "2.1.25"
       }
     },
     {
       "data": {
-        "checksum": "f25dcf6a4c7c543d02f481cb3c2214121411ac360d2e40d216829527b989baf8",
-        "contents_checksum": "d076d76898f42e3cf0cd34135b0af8dd0ae8eb5e73f5aa99d1bf0c3a35206247",
-        "size": 4020,
-        "source": "components/google-cloud-sdk-bq-win-20250523104322.tar.gz",
+        "checksum": "75f3592cf7fed57de06ede3989b89d381238863089b6ec1ef9d2efa44e692e37",
+        "contents_checksum": "abb474420cf1edac102c46ac1f8e56e14423512b89b2302274680fc67a41332f",
+        "size": 4016,
+        "source": "components/google-cloud-sdk-bq-win-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1571,8 +1571,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "2.1.17"
+        "build_number": 20251031202127,
+        "version_string": "2.1.25"
       }
     },
     {
@@ -1582,8 +1582,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12 install.",
-        "display_name": "Bundled Python 3.12"
+        "description": "Provides stand-alone Python 3.13 install.",
+        "display_name": "Bundled Python 3.13"
       },
       "gdu_only": false,
       "id": "bundled-python3",
@@ -1602,7 +1602,7 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.12.10"
+        "version_string": "3.13.8"
       }
     },
     {
@@ -1611,8 +1611,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12.9 installation for UNIX.",
-        "display_name": "Bundled Python 3.12"
+        "description": "Provides stand-alone Python 3.13.7 installation for UNIX.",
+        "display_name": "Bundled Python 3.13"
       },
       "gdu_only": false,
       "id": "bundled-python3-unix",
@@ -1630,15 +1630,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.12.9"
+        "version_string": "3.13.7"
       }
     },
     {
       "data": {
-        "checksum": "e4cf440e5b04362165b35190075dc3cfa09d5f4193eaf5002743695fb4d60e6c",
-        "contents_checksum": "4de425f34c44ba66a36a5973cb9d1b5dee1979bfb541fb3d5530197dba6f7f4e",
-        "size": 93610468,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20250502143716.tar.gz",
+        "checksum": "6120960471e1dbc378026ce4172d5ad010866c5b14a2223029e034dcb6c09358",
+        "contents_checksum": "d0852ae9c13c02d847b10c392fab52a8d9630a0d1a1590e84f01b20d1b93571d",
+        "size": 145334617,
+        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1646,8 +1646,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12.9 installation for UNIX.",
-        "display_name": "Bundled Python 3.12 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.13.7 installation for UNIX.",
+        "display_name": "Bundled Python 3.13 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-unix-linux-x86_64",
@@ -1664,16 +1664,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250502143716,
-        "version_string": "3.12.9"
+        "build_number": 20251107144733,
+        "version_string": "3.13.7"
       }
     },
     {
       "data": {
-        "checksum": "8847c7c93d5ebadc114622563abff1b4d1b5e836d394836f31185ee1f4338531",
-        "contents_checksum": "4d7197b9f354cf257448c0cb3dce00e532d693d424018152f7e5f71e89cfdefa",
-        "size": 19948672,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20250718154810.tar.gz",
+        "checksum": "bacb23b5100aec6e235a6681e66de846c5531a9713603fb4ce514df22e3401d2",
+        "contents_checksum": "1b5833e1596260cd5f452d93e2510b016ed4b89a6c449176796681c8724e720d",
+        "size": 20224300,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1681,8 +1681,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12 install.",
-        "display_name": "Bundled Python 3.12 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.13 install.",
+        "display_name": "Bundled Python 3.13 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-windows-x86",
@@ -1699,16 +1699,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "3.12.10"
+        "build_number": 20251107144733,
+        "version_string": "3.13.8"
       }
     },
     {
       "data": {
-        "checksum": "773dbb1945a6686521f4852b0cef8958bc02e7f8847fb278a571a0a7e3128c2c",
-        "contents_checksum": "c7a19db17deecec147b5acdf3ba418c8f2fe3840d4674e57a4b2a246a3d5a2f3",
-        "size": 22268162,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20250718154810.tar.gz",
+        "checksum": "4732ee64d11ebe9ca8ce62c92b90e6b5a09d16334076861dfcf3cee6fc6352a2",
+        "contents_checksum": "6a342481c37bea9d0c4f44565281031440467d687304f96e7237c2ac841d17c1",
+        "size": 22671865,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1716,8 +1716,8 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.12 install.",
-        "display_name": "Bundled Python 3.12 (Platform Specific)"
+        "description": "Provides stand-alone Python 3.13 install.",
+        "display_name": "Bundled Python 3.13 (Platform Specific)"
       },
       "gdu_only": false,
       "id": "bundled-python3-windows-x86_64",
@@ -1734,8 +1734,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "3.12.10"
+        "build_number": 20251107144733,
+        "version_string": "3.13.8"
       }
     },
     {
@@ -2210,10 +2210,10 @@
     },
     {
       "data": {
-        "checksum": "ebf8c29adcb8254443c90fa3e9c12243f1dcb81bc181b3fce7fd8ee5ad18ab92",
-        "contents_checksum": "356d405a66225d17cb9f89d5e74ef6764ac7e44c723c3e712d3b89ffe853ba0b",
-        "size": 56206011,
-        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20250808155822.tar.gz",
+        "checksum": "6c6bd30603e61a3b328b61b8bffd76583405b50145ae049d7786cf18d988f4ba",
+        "contents_checksum": "8637a7b08e378b7cd2d34af696fb94e1313d5ae5181888a20e30194a8a904a18",
+        "size": 56914837,
+        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2231,8 +2231,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250808155822,
-        "version_string": "1.20.1"
+        "build_number": 20250929142209,
+        "version_string": "1.20.2"
       }
     },
     {
@@ -2536,15 +2536,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "2.18.1"
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "3c9c41cde82fea6de58a93c56bf0bf71b3503dd1c13568d6c0d7220ffa0c6886",
-        "contents_checksum": "3b0cb45e3835b4d8910a40b073950638c88250674e9832c9841974d8394f0c4b",
-        "size": 15594567,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20250822133333.tar.gz",
+        "checksum": "f13e089f19906bf8c31d2feb7ece3c736445ff21ea57b640251d268012eed172",
+        "contents_checksum": "ede9ec54de5d2d11595c37b76ae1e87f195e2ae54b31a76c448cd89577794b59",
+        "size": 15446507,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-arm-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2569,16 +2569,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "1f79ccec947b934cbf245ad8b4a0d6d6235c398f167c6356d5cda7577524af80",
-        "contents_checksum": "39914a2bbc0666b3c069918911fc03c8f5b1c1616f9a42a880b554ac1c5bbdfb",
-        "size": 16373545,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20250822133333.tar.gz",
+        "checksum": "0c628deff84f7e7330186bd467ebe389800e11f375c94938104fd53d3aa79858",
+        "contents_checksum": "fb02b34ac5238057041354730ce2c4228c70432eacdf881c4978ad4f765e21a0",
+        "size": 16209590,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-darwin-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2603,16 +2603,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "8dbeaadde08b2443cb7c0d18ffbff682dbfabfee2ce9dbe35379b63bb4bb9103",
-        "contents_checksum": "2fe41f9c8aabe2a194b44df6dd02b3511dc3c7c83618e345495a4504a9063445",
-        "size": 15370203,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20250822133333.tar.gz",
+        "checksum": "120bc22776ea726d2a6431ccfc6e65752688d0ca4f713472240fcb434d79b1a4",
+        "contents_checksum": "eb88c2d5070915ba38d561ef6b145e026100e6b9542274a4c44ab19ad261f4d2",
+        "size": 15211552,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-arm-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2637,16 +2637,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "bb2df6fc40ac5a2e14685fa9c10da5cc035d4efef8460020d93f66a95edc4548",
-        "contents_checksum": "d736231c99437689c385eb2b93ad5ce8a109e754dca5b97de4f3d463aebe70e6",
-        "size": 15556160,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20250822133333.tar.gz",
+        "checksum": "92bf10a9a2a3fbf2dbb34649f33ebc7cbde55198332bfaae6089b4082a86fcd0",
+        "contents_checksum": "1721da0f538ae8c50099e6fc5f4dabdc4fdffa53db5e35ff568c7108f2e124a0",
+        "size": 15409221,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2671,16 +2671,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "f00598644adc93f562c9d1c37e1da52b0c459a5626baacec8d396138c5f094eb",
-        "contents_checksum": "12c0b67babb62155c819e600fd808f4ed0a90fda1912a7dd4961b2c69b8b2a23",
-        "size": 16463005,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20250822133333.tar.gz",
+        "checksum": "cf26370dec58ea6374f9cc85de474182ef599c64f8c6a551ae91d037a631e6a1",
+        "contents_checksum": "ceb335812013a11f9f6d37ef5921d9410d80e20b952a574130104ec381368acc",
+        "size": 16292146,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-linux-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2705,16 +2705,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "06b3506b8554e54e1c4450092a7517ccd95f0e0b3b40542258055cdcfc51bfb8",
-        "contents_checksum": "d07fa3671e5950d3f5a2c434174b4fecfff5d35d984f085a8776da2c73a0ecd1",
-        "size": 15591813,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20250822133333.tar.gz",
+        "checksum": "a96e0578c2d4051624bd84bee2b096139e1280218e89cd4489d8323e541ee7d7",
+        "contents_checksum": "8ffcec5e731b909ac9a3c4799e4d91aa8870a965d1b6a53c73f563a336c0ffbb",
+        "size": 15437731,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2739,16 +2739,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
       "data": {
-        "checksum": "0390b44cf8620edcfc8e278c0565614a2d6dcd199bc1450db9d3a51e4db408de",
-        "contents_checksum": "bf70ee154e7336d53c6d40fe6a4d5bdc5c41c8e5fc3a8bf0353913d782b2be7c",
-        "size": 16323538,
-        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20250822133333.tar.gz",
+        "checksum": "a95c3e8f912e4e7486f96ca643d9f272d41fa7a144416f02a110c759e38d2ac0",
+        "contents_checksum": "512ea7b0e1f7265be8233dedb290e852cbf407ed79c509fa809afeacfc81d2db",
+        "size": 16151946,
+        "source": "components/google-cloud-sdk-cloud-sql-proxy-windows-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2773,8 +2773,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "2.18.1"
+        "build_number": 20251107144733,
+        "version_string": "2.19.0"
       }
     },
     {
@@ -3083,15 +3083,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.132.1"
+        "version_string": "1.137.0"
       }
     },
     {
       "data": {
-        "checksum": "b22f8c4736dd0d25d71460a9e372c8fa1fa7175447f3a56bdb999496e371bd96",
-        "contents_checksum": "7ef14591096cebacfc002204fab403431bf0433ddbefeeb1519e8141fa606757",
-        "size": 137066450,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20250718154810.tar.gz",
+        "checksum": "83a1c4edc7659cfbfb56d243ec086e3ba5d15aeffdbd6d9513caf5bc8afa0d05",
+        "contents_checksum": "fa9081d527a33c1269c1be1ccea034c2a800763daf9beef2e3ae400622450e25",
+        "size": 138856602,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3116,16 +3116,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "1.132.1"
+        "build_number": 20251024121634,
+        "version_string": "1.137.0"
       }
     },
     {
       "data": {
-        "checksum": "ff14205f4b19452a7aeb146012c16965bc1134057b7bed956c87ecaabb3ea46f",
-        "contents_checksum": "4a1f014730ded6fb849eca325565886c099abaf00c11016449ab69498bedfcc9",
-        "size": 142910144,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20250718154810.tar.gz",
+        "checksum": "8409b0582cea95b02c532ab836e8e7a20e920ecd2b9a5679cff7f9444f0f18c6",
+        "contents_checksum": "15e8af8f8799633d07a4f9156173096476985a7ba107202fa4a68ab78472f7d6",
+        "size": 144755349,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3150,16 +3150,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "1.132.1"
+        "build_number": 20251024121634,
+        "version_string": "1.137.0"
       }
     },
     {
       "data": {
-        "checksum": "4650f6f7bee55be7c658169d06cea930baad8ac887860afa972e0e8c5d8f7987",
-        "contents_checksum": "b7f71ec88eae09bb90ad79abdf54eac3472262d6fa36b5159c809603cb1dfac3",
-        "size": 131661682,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20250718154810.tar.gz",
+        "checksum": "3ee7aba1c1346aa970d1b7f9229455a9253db11bc8d6ea74a1a795b58d63b77f",
+        "contents_checksum": "d14ef724ec2d962b26bd10a15e302e7485c2dc055b0a7ce8d4d7e41cd9563223",
+        "size": 133396187,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3184,16 +3184,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "1.132.1"
+        "build_number": 20251024121634,
+        "version_string": "1.137.0"
       }
     },
     {
       "data": {
-        "checksum": "f3e9de0c32c3581be2b88a97f38a2c4f9218e8bd3e969527e5579f8c381060a1",
-        "contents_checksum": "dbd5e1ad338d74d593cddb3fb2d5334f650a1c208c7204b8a7af223e2bc837ec",
-        "size": 139721765,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20250718154810.tar.gz",
+        "checksum": "035b33da21368e9656fc2336afaa8522cab9156bc7145ecb90078c75e0eb89a1",
+        "contents_checksum": "94bdd29121a93efc5ab241e3f98c103d2d59333fcc36647bafc851fcecbc7418",
+        "size": 141497798,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3218,16 +3218,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "1.132.1"
+        "build_number": 20251024121634,
+        "version_string": "1.137.0"
       }
     },
     {
       "data": {
-        "checksum": "dfb99d694cb4cc3ee28e5960f4c149a8e3ee3b3df6c99f0b5f4be7c09edeb0b3",
-        "contents_checksum": "a0bb09b505bd2e2a599dcf0c8b845fe9775cf7b2a7b7cf3c791487456b7ea967",
-        "size": 140629660,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20250718154810.tar.gz",
+        "checksum": "c782f68931857b53f7342ebc0322da7a74736bd16682a8c6eefa66d9ed12073d",
+        "contents_checksum": "9236d555e53de78003b2105319121cada9c76cffc3b045ab1a1bc4c652e77839",
+        "size": 142428274,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3252,16 +3252,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250718154810,
-        "version_string": "1.132.1"
+        "build_number": 20251024121634,
+        "version_string": "1.137.0"
       }
     },
     {
       "data": {
-        "checksum": "183e7b991bef28f996ddd4756fd6bbb1d4b016785784302086e51645f67de093",
-        "contents_checksum": "b95b229e401e5e5233ffa03527c6ff366d79937c54d318290dccc266343d54a3",
-        "size": 23364799,
-        "source": "components/google-cloud-sdk-core-20250829143545.tar.gz",
+        "checksum": "9d09a7f6038852a45225561e3b2486ab0c3a34d073039fe3ce62c396234ca1c2",
+        "contents_checksum": "65ef71b6099ced9dfcf6aeae595e9cffd53e039afaa6c0bfcd473d4bfc9dc391",
+        "size": 24425688,
+        "source": "components/google-cloud-sdk-core-20251117224618.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3283,16 +3283,16 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "2025.08.29"
+        "build_number": 20251117224618,
+        "version_string": "2025.11.17"
       }
     },
     {
       "data": {
-        "checksum": "9e1b69acf123fd2a9a5bdf17f3a559e96db764b8c32b8d9eb6c949361c1ded2c",
-        "contents_checksum": "1805b5105daf70f8c67e22971c7826eccfcaa955b471294c74cdb15dabb10fc8",
-        "size": 2325,
-        "source": "components/google-cloud-sdk-core-nix-20250523104322.tar.gz",
+        "checksum": "9c9d98d4ee02c8b1e6f7a6987513ffef90e0cf39d5699a5b3d75089bbd29a553",
+        "contents_checksum": "03936b9be628bdb92a2c94609da221957750bc1c9e7b5ceeb9a531b57a8424ce",
+        "size": 2326,
+        "source": "components/google-cloud-sdk-core-nix-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3320,8 +3320,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "2025.05.23"
+        "build_number": 20251031202127,
+        "version_string": "2025.10.31"
       }
     },
     {
@@ -3861,10 +3861,10 @@
     },
     {
       "data": {
-        "checksum": "483d331c202760130c0b1f3ea9bf15a478331a26100380a08a9fa4fed876082d",
-        "contents_checksum": "c7432be979ca4a3cc0ca3f9bf3c1bb1414092951b8192d7bd8c8061b244598d1",
-        "size": 1463587,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20250613150750.tar.gz",
+        "checksum": "d3beb0d87a23018dc7683da30ffa87898a7f8307fe142b160f1897a01695a3c3",
+        "contents_checksum": "81916b45eaeacf3fbfe45ce1da0c26d97bdf6137fbf033ff9e3734b185ca4485",
+        "size": 1497012,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3889,16 +3889,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "3d3bee831b33e4f9fd46b6aea30a48d937b64c8236854562f9efe12f265b981a",
-        "contents_checksum": "d75b5df4174a338f9c44034ebe3b60f9044c36aec1b7251ea9d7ff5ef68246fb",
-        "size": 1529989,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20250613150750.tar.gz",
+        "checksum": "ade5d190be0f0f5c5f1de57f254f03022d05e12ca98208dc6b4ce0526d2acc4b",
+        "contents_checksum": "92f7cc830a521e352622413f3d48b86668525c94821a6222b02627ca1e0c599e",
+        "size": 1571435,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3923,16 +3923,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "7b0d8376f7d3083bb68924148a48b7662e07a610bbfaf0dfde70a5ea889096f2",
-        "contents_checksum": "d48e9f45e899d7df87790256c6e36fdf490b9c021aef21f86864bab985c14bfd",
-        "size": 1435420,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20250613150750.tar.gz",
+        "checksum": "2eb1bd65d54568d84fdb334387c843615b6fe9dbae2353201ea4409678bfe5b2",
+        "contents_checksum": "b241b502d25d6fa55001fffb6b4f1cde071499afbb83f8dedf89a354a8c45b33",
+        "size": 1427713,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3957,16 +3957,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "b9f3b0d5a96e15d6befd1a63000e388bbbc4d8be2bfd2f171267fe689dd0f059",
-        "contents_checksum": "ecc0a383e39d6830f98f7a8f03578e72d48e387de3616f22e93a80dece75d92a",
-        "size": 1449173,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20250613150750.tar.gz",
+        "checksum": "6b8a9b3f88dc05602e9861e03e2673de39fa7036348c0f725f67e1a063791277",
+        "contents_checksum": "c9558fa074a4952254cfbbd7efdd5cd02d4dc5d91f57f93a1ad937bba5bab4eb",
+        "size": 1474591,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3991,16 +3991,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "b01bd3b2939f1fcff0ee7f5c0484bdc8abb9e91078bc1fd52f7eaecddb9d6b2f",
-        "contents_checksum": "266dfaaf7e1083085e27196f449ea63fbd0aa547665d17d8d248895d4b197301",
-        "size": 1525557,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20250613150750.tar.gz",
+        "checksum": "053cb93ab55025e927953255290b1f44f890206543ccaf27eea791bfdca839f2",
+        "contents_checksum": "cfd2ea28167abcf00fb1400b94f5f101de4cc79e14e6976be9dbf56af6f4d1a1",
+        "size": 1531280,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4025,16 +4025,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "2323a4d299920851d1b56ab70d8332b5bb83fe4291c25a30641114f3c6ae47b7",
-        "contents_checksum": "a6d9cb2bbd9bff32e1ef0d4b9e33fd14d3457a2e68e0a655295cb08ed22af491",
-        "size": 1481232,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20250613150750.tar.gz",
+        "checksum": "40982f43d4433f82a6d0c0eb3ecae2f2a4a55b33a5e7caca938bd92908f64d12",
+        "contents_checksum": "ede923a5d32956498cf9fba7b8def1e9fbe0d80a7888b44fdd97e76446df9622",
+        "size": 1486788,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4059,16 +4059,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "1e3f6823e717e7ce3ef3384efd15153847aecb24c5f167f072c6942b1949ffac",
-        "contents_checksum": "69ef70a70f9e6f01fa304c782c3f7367c678f44e47e5210315aa66b1903eb5d5",
-        "size": 1553467,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20250613150750.tar.gz",
+        "checksum": "4ce4c29445dbc1e010c4f84609123364a5dcdfccfdae61dd484d7cdd930ed96b",
+        "contents_checksum": "2e9c6221c5a3dd330787295b7ad67107f5c905bc43a6e8a76c03700aac29bab7",
+        "size": 1538789,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4093,16 +4093,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250613150750,
+        "build_number": 20251031202127,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "6b9765f6cd638fcece6475a52c61bd0641a8a3c65d625f841464d3e5a459bd32",
-        "contents_checksum": "3245cabc55bedc05cb13cb1a674abb7534ab1ecf6f1999fade047c748ce85975",
-        "size": 16902197,
-        "source": "components/google-cloud-sdk-gcloud-deps-20250418150427.tar.gz",
+        "checksum": "7567776d3924f5cf13bbf7e29e645249a4732db2f9d61484556374e9ed9c9b5f",
+        "contents_checksum": "b3c03ddd545fef26a38d709f717330041494e1167f96302b73b69b97078dffeb",
+        "size": 16873864,
+        "source": "components/google-cloud-sdk-gcloud-deps-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4126,8 +4126,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250418150427,
-        "version_string": "2025.04.18"
+        "build_number": 20251107144733,
+        "version_string": "2025.11.07"
       }
     },
     {
@@ -4370,10 +4370,10 @@
     },
     {
       "data": {
-        "checksum": "c547eece94ddf0319033bd9e8e514e8512aa2fa235a5d43e7714f8a87df5ee77",
-        "contents_checksum": "aa827e360c1691ee7000f5093471901d645aaab6507610e9beffe44ac75e8316",
-        "size": 8351830,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20250829143545.tar.gz",
+        "checksum": "7db41d09ccaec3ec2c9d7972ec6bdf48d9b96ca334b01a8137fd0ab51e06c88c",
+        "contents_checksum": "3da8a2509cb55540c5bf96832b261dc973a2674e59be4ae87df767a7064c48cb",
+        "size": 8727295,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20251117224618.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4399,7 +4399,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
+        "build_number": 20251117224618,
         "version_string": ""
       }
     },
@@ -4709,10 +4709,10 @@
     },
     {
       "data": {
-        "checksum": "df66d977e2a4805bd9186c2beb952dc46908f7d61f3dc7ca49c8156816b5a519",
-        "contents_checksum": "ca0348a8fff5aafa134fa26ec07c00176576fa6d77ff36f91b61350e77259328",
-        "size": 1950,
-        "source": "components/google-cloud-sdk-gsutil-nix-20250523104322.tar.gz",
+        "checksum": "d42ddb5d29a028aaeaea9fe8b6fe6f653222ae0a21d2467681f62257a5a4154a",
+        "contents_checksum": "e93774d79da5cfd4b40a623ce538cd687d7e5697e21cae518d927f00051ae1d0",
+        "size": 1949,
+        "source": "components/google-cloud-sdk-gsutil-nix-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4738,16 +4738,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "5.34"
+        "build_number": 20251031202127,
+        "version_string": "5.35"
       }
     },
     {
       "data": {
-        "checksum": "322dab9e02b7830020c064ae6d22e0eaa613c89b7b1d1cb4cbef83378e071975",
-        "contents_checksum": "018c43b01757a32f6ca05f7fc332f07526e899b1e4f46ef8f79ba796d60076eb",
+        "checksum": "5e212c7b6ebb0ad6d5c710a657b11a48eb9f51f2f7794e0418ea7cb0c5851d01",
+        "contents_checksum": "fe9a8ea5a9d7d0ddba221c3469bcfd94c946e8076194df0ce30d7fa434ddbcd7",
         "size": 4070,
-        "source": "components/google-cloud-sdk-gsutil-win-20250523104322.tar.gz",
+        "source": "components/google-cloud-sdk-gsutil-win-20251031202127.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4770,8 +4770,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250523104322,
-        "version_string": "5.34"
+        "build_number": 20251031202127,
+        "version_string": "5.35"
       }
     },
     {
@@ -4803,15 +4803,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.20.851"
+        "version_string": "1.20.853"
       }
     },
     {
       "data": {
-        "checksum": "41ec5fec7999dfa690e7f490ba898f38088d1d07a52f83241494163b233df800",
-        "contents_checksum": "0df072df194fca6c466838078a7ceb307c75b0239f7330fbd2725b0e08c9a1be",
-        "size": 27659333,
-        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20250801150402.tar.gz",
+        "checksum": "21039eece28ff3f4a56d04f916645fc884be811d08c9290f0e54cb591d5ad629",
+        "contents_checksum": "9fa49618515f7ec9fed53bd65b07697a1049dd8b61a22ba34ba019b1650e5303",
+        "size": 27880622,
+        "source": "components/google-cloud-sdk-istioctl-darwin-arm-20251003162623.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4836,16 +4836,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "1.20.851"
+        "build_number": 20251003162623,
+        "version_string": "1.20.853"
       }
     },
     {
       "data": {
-        "checksum": "63618d99a0a9649a93f76aa47cec289934fe7df77f99920b4d3d70ba0c944ec4",
-        "contents_checksum": "a3baf0988370e9e75fed5b7900a85ca1cf819496029619d8474142647ba6d8f9",
-        "size": 29251240,
-        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20250801150402.tar.gz",
+        "checksum": "6f24a54a14ada4c7ab224b8eafa6b03fcc93dadf2898162a41d9be6143059e27",
+        "contents_checksum": "8e834b89ffecb0df434473e6083ac77d489b04691bab98f27664e6bdc65b2cd6",
+        "size": 29489087,
+        "source": "components/google-cloud-sdk-istioctl-darwin-x86_64-20251003162623.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4870,16 +4870,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "1.20.851"
+        "build_number": 20251003162623,
+        "version_string": "1.20.853"
       }
     },
     {
       "data": {
-        "checksum": "a897cbfa885200ee3cf77dfa47dcb90b9dc2de1b6d51ca37472d62d2a2c3f179",
-        "contents_checksum": "407046938066f6ac74510281c00e934a2efa15072a5806c7767bc3ff90e95c17",
-        "size": 25824534,
-        "source": "components/google-cloud-sdk-istioctl-linux-arm-20250801150402.tar.gz",
+        "checksum": "41dce1163881e6beda93ef51cb5ca48e85e955253000b409d432037af680ac7b",
+        "contents_checksum": "6b2672274bc0ef4a99be7bf239d59fe42dc861d3f7b0c891e6e34c819f14acd1",
+        "size": 26035631,
+        "source": "components/google-cloud-sdk-istioctl-linux-arm-20251003162623.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4904,16 +4904,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "1.20.851"
+        "build_number": 20251003162623,
+        "version_string": "1.20.853"
       }
     },
     {
       "data": {
-        "checksum": "577a637648c56849e378444fc9e2dbde1a90725374bb68b30cde13e02a36b6bd",
-        "contents_checksum": "2c9b03ff136b58c69d68a958871686c1b1af49206119aef123c99165b72911ab",
-        "size": 28207683,
-        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20250801150402.tar.gz",
+        "checksum": "4be84b7055c663a2c56f890e38073b4bc3b09e6ad491d67d75f185b1d2ad2444",
+        "contents_checksum": "fa0b10b560827c90eb56d7303c6577ec465b1053de925955a0fe6c2d5c17c6bb",
+        "size": 28434453,
+        "source": "components/google-cloud-sdk-istioctl-linux-x86_64-20251003162623.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4938,8 +4938,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "1.20.851"
+        "build_number": 20251003162623,
+        "version_string": "1.20.853"
       }
     },
     {
@@ -5146,10 +5146,10 @@
     },
     {
       "data": {
-        "checksum": "34365c0e580034ae506714c5aca963ab4eec01bd7f41efa3ba199460aeeb882d",
-        "contents_checksum": "ffabc6548f3e3493426cf0004533e785f39e4280a66cdc21ec8227881e9dc837",
-        "size": 110205280,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250829143545.tar.gz",
+        "checksum": "e8cd2ccef9a6bf81655182de69b9e2434cd01cdf61d882bafe3db9bf6510053d",
+        "contents_checksum": "068088641d9f587a92acd17c6128497320d38c788de8e69fdd018763ce3f3a1e",
+        "size": 127085012,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5175,16 +5175,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
       "data": {
-        "checksum": "b162a6ff7817c8ab1daccff9d1ba2777b89cc19ef5ba3ec2798adf4b8aa6633e",
-        "contents_checksum": "e5f2698c892a6f85e8e8f04acc54b12a7ec4d426b15b85bcb852fb1c62468b25",
-        "size": 118098583,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250829143545.tar.gz",
+        "checksum": "8bfa1f051bede30d8bcc17a0668c0e407abd4e4914e54e842d6ff05e9f34bb28",
+        "contents_checksum": "d16bae6d53a0a3221cdd4012041c747ad90a4c68b35309d07ed0cd626cfdd142",
+        "size": 136223021,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5210,16 +5210,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
       "data": {
-        "checksum": "6e289a12972baa3abca97a6ee696c0c95ab43c523056efe468543f8db9359414",
-        "contents_checksum": "715ec2b0bbb12566e796326faaeb6699450a2ed5dc4fab7112bd848f081f04be",
-        "size": 109683278,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250829143545.tar.gz",
+        "checksum": "7550e9a1cd868516c66b16074266beddcbbabe6b0396693168504534d167daff",
+        "contents_checksum": "e744b65b4dea14833207ce52297c4200ae8c2dc045a12b2fa1051eb208bd3e2d",
+        "size": 125767833,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5245,16 +5245,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
       "data": {
-        "checksum": "30bb641aea2916c98b3612901677f3e6cc1848c304965086b6bd945d7e73be5e",
-        "contents_checksum": "fb542e67d19a45cabc63f8e41c029e8122a8c57a3d32f775bf844ea86807653f",
-        "size": 107065034,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250829143545.tar.gz",
+        "checksum": "56c8978a7e0dd7970a2fdb66087f217c53dad065acfbce9aa7e3082496e08513",
+        "contents_checksum": "599bb2b307841e8d75f36e44b89fc29e8507e241da8dc9655036b93f4d1d8611",
+        "size": 123566553,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5280,16 +5280,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
       "data": {
-        "checksum": "b0c67b9bae937edb74da0aa9e77ec3369f1a50c2d1be2788bf6b0078cfd923ad",
-        "contents_checksum": "d040a24a73eeecb598803bfc3ae6c8b6458059a366cd7f7df8f6322d70efbbac",
-        "size": 115757628,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250829143545.tar.gz",
+        "checksum": "592046c07b10ea32f214e88ab34a45a76fe778c15e0f72fe1264da39c082488c",
+        "contents_checksum": "f5954aa200048227d28dcbf171883dd5429417460a0e0e1454b0b0aa0993fa18",
+        "size": 133526694,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5315,8 +5315,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
@@ -5525,10 +5525,10 @@
     },
     {
       "data": {
-        "checksum": "25ae884a4c13902b10d7107aac5352ea31cb94fef3616b4f6354955e96a9d535",
-        "contents_checksum": "8bb00fefc6a64e3f314e5df9149bc18ebfea88d189ddfc6033162e96159276f7",
-        "size": 112438836,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250829143545.tar.gz",
+        "checksum": "3f84e0d7b20310d824654f1748c8f46db84bccaa66a72a6dd4df6fcf6bb4d3d3",
+        "contents_checksum": "e54ef83dbb2d42bc1a32bd6c140d346ade0df79bc11da243cd0e1609e92b82ce",
+        "size": 129760224,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5556,16 +5556,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
       "data": {
-        "checksum": "ecb8ad26317674f75dfc41fa685172e5a365c1be10a207a1308802a4a1ec443a",
-        "contents_checksum": "05ebf013282d3ade647cd75f2ef385e8b0cd37bf6021a85eb486c4bca12d96ae",
-        "size": 118866788,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250829143545.tar.gz",
+        "checksum": "be6b51ee6853faec93505403c8a501e5c9808f9bed1c0e5cd9e6b1bc4ae1c22a",
+        "contents_checksum": "8d1b93566c1a0926e04f4816f805f1a2423ae5997ef52c088a5a2b407ebebd77",
+        "size": 137113897,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5593,8 +5593,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.33.4"
+        "build_number": 20250929142209,
+        "version_string": "1.33.5"
       }
     },
     {
@@ -5794,15 +5794,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.6.2"
+        "version_string": "1.6.3"
       }
     },
     {
       "data": {
-        "checksum": "51e28ab67a6352f93bd04c05dbd33334b9890836c14eff8f1f7a41ad7785711d",
-        "contents_checksum": "35a9eadd293ae5fba38aa61ea969c3e82c21177196c502b9c9b2260e1b4043af",
-        "size": 23493550,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20250221145621.tar.gz",
+        "checksum": "6d442c09341363e420964a19bff667a2c39a2c072ac0e7f840396eded7931b37",
+        "contents_checksum": "c8cbc203b4760a4dce9bddcc38d3829240b036bf53a01bfe7c6cd1ef141c854e",
+        "size": 38281209,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5827,16 +5827,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.6.2"
+        "build_number": 20251107144733,
+        "version_string": "1.6.3"
       }
     },
     {
       "data": {
-        "checksum": "81d82036c024afb16394ae5b58dcc125dd7816396232f1eecc585b3bce920eeb",
-        "contents_checksum": "358ae93eb9f5e8bd05ab501c9bfee402e1850a6ba5c99384fb6caca868b6d4d3",
-        "size": 25008774,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20250221145621.tar.gz",
+        "checksum": "de3a771357298c0bc307e84bdf4f1f1a7ec79b6e5ea234de9c285230d317b3b5",
+        "contents_checksum": "eb469a5b04842829b377f31b8fff67d9897f5e6d54016c82311f2ac89be728f6",
+        "size": 41131680,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5861,16 +5861,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.6.2"
+        "build_number": 20251107144733,
+        "version_string": "1.6.3"
       }
     },
     {
       "data": {
-        "checksum": "2db2e8d592ba1e9eb417c4803ae299a39038c485ab6f4d3fd4addcc58f088cc6",
-        "contents_checksum": "da35fdd6c353cd33b22aab2ec78bbbf17d51f7c3abdd539766df3e85d41264a7",
-        "size": 30573560,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20250221145621.tar.gz",
+        "checksum": "10803632b465d6a4b25b28e6ef24870173a7e59ab86eaa5a1e9b5a296bebe91a",
+        "contents_checksum": "dae1b6cde7a74c352a625de77f4cef1e9480572a63b2c505ae85fd53aa04a83a",
+        "size": 42088076,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5895,16 +5895,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.6.2"
+        "build_number": 20251107144733,
+        "version_string": "1.6.3"
       }
     },
     {
       "data": {
-        "checksum": "d7bb087767534ef990401feebbb47a4ab0f92b71a57eb2a52a5cfe9b63f1e0d4",
-        "contents_checksum": "fa027b5be92bed96e0b1c65f93019cbd85352fc1e161af8d0137728d9466245f",
-        "size": 33140716,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20250221145621.tar.gz",
+        "checksum": "a5d128c952245f81423370bf208b9a843de880ebe528156aa39bb2395c80fb81",
+        "contents_checksum": "f0633b2e07eea792d0887871fe2d3aec521a7766b9cc24664e32a1bd268b0e98",
+        "size": 46020439,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20251107144733.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5929,8 +5929,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250221145621,
-        "version_string": "1.6.2"
+        "build_number": 20251107144733,
+        "version_string": "1.6.3"
       }
     },
     {
@@ -6195,15 +6195,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.36.0"
+        "version_string": "1.37.0"
       }
     },
     {
       "data": {
-        "checksum": "3ee9b4712427cd162ee8024947f2bcd7d0361a35ecad48d6df9dfcaa8f85fe2c",
-        "contents_checksum": "1c30206edf8292c393fe25fc381c3283a28908bde26b30090cc570c3e789bb78",
-        "size": 48086454,
-        "source": "components/google-cloud-sdk-minikube-darwin-arm-20250530172306.tar.gz",
+        "checksum": "27cf75b68f9771b462227d6107d2fe8efdee6e1782e1d140c77301982f8bf325",
+        "contents_checksum": "bf2f96285e93bcd010062588c695c75f770d7b453f2d45c72edb51da0eb9b3f3",
+        "size": 51219320,
+        "source": "components/google-cloud-sdk-minikube-darwin-arm-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6228,16 +6228,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.36.0"
+        "build_number": 20250929142209,
+        "version_string": "1.37.0"
       }
     },
     {
       "data": {
-        "checksum": "ae45147244c8f61d085c2cc642642bddb3ea746f17190961fe5fb32d5e82d7e0",
-        "contents_checksum": "d3cc1535d6dfbe3ba73e3ae930f5fa03ec2a3f46e1030a5bed7aec4273d7d8f2",
-        "size": 50017901,
-        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20250530172306.tar.gz",
+        "checksum": "eb1db70ca7e833a9f5c629c86a70d8e5723e64c8bc114c48a63269ce269ef55e",
+        "contents_checksum": "dedf9c8818eed2863c518da6bec1a7581d64bd93b9f551e6c13ff2059361a676",
+        "size": 53251460,
+        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6262,16 +6262,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.36.0"
+        "build_number": 20250929142209,
+        "version_string": "1.37.0"
       }
     },
     {
       "data": {
-        "checksum": "44b0e1b639875e2034be06173db7a48ced9c0421979341f02b0b54561a362789",
-        "contents_checksum": "5d3e03adabf6312ad674e8e870c3738fe836e11593794d295607366f16fcabe4",
-        "size": 46840933,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20250530172306.tar.gz",
+        "checksum": "9ddc123d9136c7c1cc887385395b5f885d0479cca99332eb6addb05d1504814e",
+        "contents_checksum": "9d24a9591a9362cfed6509943a439a4022e65486bb294e01e16d02c7d7078bc6",
+        "size": 49686375,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6296,16 +6296,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.36.0"
+        "build_number": 20250929142209,
+        "version_string": "1.37.0"
       }
     },
     {
       "data": {
-        "checksum": "5cbeffcca5b12db64aa0cfb03e82706ae9bbd876765fd75ac5d5c8189b604f10",
-        "contents_checksum": "e942897c19afdc0bfd59ad9db8e868a5c18af23a153bf4a2653c605085d2fba3",
-        "size": 50025838,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20250530172306.tar.gz",
+        "checksum": "0aefe43534fef78294d28681541edb115dfd905acad2b0b4a5cecab72266f3cd",
+        "contents_checksum": "599bbd593e95049d248c8e90cf4a3ce89bd71cfb298c4bceb18b90aca278bf9c",
+        "size": 52972171,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6330,16 +6330,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.36.0"
+        "build_number": 20250929142209,
+        "version_string": "1.37.0"
       }
     },
     {
       "data": {
-        "checksum": "1c9b6057ffa11dc2797370e16a3a7503f819c1d1513ab8b92570ee3c4f3ecbc6",
-        "contents_checksum": "9f750cd27fbaaae3ec556c1f05f888b250881fd1e8b43eced2eb83307bb855d2",
-        "size": 50165432,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20250530172306.tar.gz",
+        "checksum": "ab382b8a9281f08bcdb6f4a0f83c0db0eb8dc6b1a73dd8395ccff5b8e0287c33",
+        "contents_checksum": "88127b8f5692a301da94e308a3b4f8e40f4c37a35b349994375295c65817fcd1",
+        "size": 53104518,
+        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20250929142209.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6364,8 +6364,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250530172306,
-        "version_string": "1.36.0"
+        "build_number": 20250929142209,
+        "version_string": "1.37.0"
       }
     },
     {
@@ -6394,15 +6394,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.22.0-rc.1"
+        "version_string": "1.22.2-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "d0efefec8f3c2d6f080f30f853ed26da02e0d6a7c454c523186b1daed7efd79a",
-        "contents_checksum": "57b902d3eddd8dc4cbabf25bb181d3d126dac9b5b4ab2148e2c7a23abd0735d4",
-        "size": 36899085,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20250829143545.tar.gz",
+        "checksum": "70198ca8821e140b6370fe14967981e463a418f9f1a3ff95a3059038beecc674",
+        "contents_checksum": "4db9fc512edda604b78c0b1a0f2ef35d0a1ca7df9af05bda79d6b66f85466c82",
+        "size": 36901090,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20251010143653.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6427,16 +6427,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.22.0-rc.1"
+        "build_number": 20251010143653,
+        "version_string": "1.22.2-rc.1"
       }
     },
     {
       "data": {
-        "checksum": "13290f7de346179d44c44e1f0ffe5103639852cf5e2cec1480565aec40950a9e",
-        "contents_checksum": "82565f87a8f246c81dfe0d1de26bd21e595aa52c92d106e7165b1fbd90f8f48d",
-        "size": 36711665,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20250829143545.tar.gz",
+        "checksum": "0345a5f22efee1653cfbadcdb4e37fa32fc2e40700d206bec1dcb9bd333363cd",
+        "contents_checksum": "9b27ce3926fdafab9facc79c8a593b27eba76c39bcd1640a7071de154356b196",
+        "size": 36711013,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20251010143653.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6461,8 +6461,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "1.22.0-rc.1"
+        "build_number": 20251010143653,
+        "version_string": "1.22.2-rc.1"
       }
     },
     {
@@ -6777,10 +6777,10 @@
     },
     {
       "data": {
-        "checksum": "b6397d282a608a2f91810d239a3ac4e5b9233cffac88f984046fb02692238bfb",
-        "contents_checksum": "1071ba8f331148cb1b9c04146d031aef8e0dd21760e78a2d7cccccbc609fddb8",
-        "size": 51527284,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20250725161220.tar.gz",
+        "checksum": "d8a4ee1ad4c03a57227397547640dfdeb9ff489f4ea9c41492f22122c88d709e",
+        "contents_checksum": "8a2352d79332f9c61dbfa992050cf9e1883c27dde993d8b3a22463ed88f8e634",
+        "size": 52214510,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20250923151237.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6798,8 +6798,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250725161220,
-        "version_string": "0.8.22"
+        "build_number": 20250923151237,
+        "version_string": "0.8.25"
       }
     },
     {
@@ -6836,15 +6836,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.1.7"
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "582d2f5f1a9d90146ce13eb2b21d26adb5bc3841bb0aa452f41257ae01642539",
-        "contents_checksum": "2498a2d9ced76a4c77d4a78b9bb47f9b061dbda90f01ca8df656637abba9a998",
-        "size": 7623482,
-        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20250801150402.tar.gz",
+        "checksum": "4bc94be42e12db2693ebc77782be61208413bc7235263cb044d7403326b0a8a7",
+        "contents_checksum": "bdf7a8e4f280047443e2304efb5d6fd226b664b8bf71b69d15b93e6aa9771683",
+        "size": 5498485,
+        "source": "components/google-cloud-sdk-run-compose-darwin-arm-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6869,16 +6869,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "bc3bb2a57c7c12d0aafd281a671a6906bd0e9aafd5bfb2850e741fed07b36c32",
-        "contents_checksum": "17af7272ee983d7020c6c5d4e012c3faba4abb369f2138d09fb2d87f9707872b",
-        "size": 8077931,
-        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20250801150402.tar.gz",
+        "checksum": "096c061a622e1678effdf02de43f922999d6a4190d696c47e310349c50763d82",
+        "contents_checksum": "8c5158b3a12be17e950ac3f77f7ffd66fe372978616a56c53aada737991a91fd",
+        "size": 5806218,
+        "source": "components/google-cloud-sdk-run-compose-darwin-x86_64-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6903,16 +6903,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "3d139c34f811d0d6de557279718e65d6bca963d26fafad86697aaffe689a37a1",
-        "contents_checksum": "1e07a38f45eb8edff15fb7317623df64cb2e25e8e6172c571d02ae02b9da6bc0",
-        "size": 7274424,
-        "source": "components/google-cloud-sdk-run-compose-linux-arm-20250801150402.tar.gz",
+        "checksum": "d62471c1064bd7e850285379c6cf5e0e018b9423208e013d2978363481f94967",
+        "contents_checksum": "b8d45ba6df321dea1232d966bdda77f4cc86b5c64368d578ffce4d3530192982",
+        "size": 5253315,
+        "source": "components/google-cloud-sdk-run-compose-linux-arm-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6937,16 +6937,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "79628b0b0027517a756803d2ffb91eb6702adec7384cab707725adcb3f32a101",
-        "contents_checksum": "10bd30f5326834779ae33a2d4dc00fb3a7e15a701d33bc52b95c50995784bfae",
-        "size": 7956011,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86-20250801150402.tar.gz",
+        "checksum": "4c33560f5ef5e2483b4535629e2d9ece5b38bc46c96a64ae008f9ff0d38b8528",
+        "contents_checksum": "ccc690296196928fa3cfbac23dff8d2d8682e9bb55776aa1daf91d7b3a421e87",
+        "size": 5726258,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6971,16 +6971,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "2edaec731d2937ee3609b8fdd7b45fd9f04e4c85cd589b5257d76975b316fb14",
-        "contents_checksum": "d07340c36ada32241d42a5b86b083446db47c62de1ce80c04bcf10190f2983d9",
-        "size": 7956103,
-        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20250801150402.tar.gz",
+        "checksum": "0b1639bd7caa723302f7efddda3a3bc9d9da1492505ad4df219f147a549ec62e",
+        "contents_checksum": "672b54726917e75eba88cce9efe1e315a6fd0b3b9ba99c1ffff923a44e300233",
+        "size": 5726312,
+        "source": "components/google-cloud-sdk-run-compose-linux-x86_64-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7005,16 +7005,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "2b7b4d1c2928a93d0469a042ee6a0a458e29bf2841d4e8fddb45a3f3fff767af",
-        "contents_checksum": "bc758d7667d295dcd918bc79d542c8109adf8808636db9517cb96e8fd21886a0",
-        "size": 8141510,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86-20250801150402.tar.gz",
+        "checksum": "ba0e7fa050af73bbb542e92764034e86e20d2c61f496dc7c8dd60a39665c746d",
+        "contents_checksum": "7f2df2d0a19a0c83ab3ace0592c4b93bc3e8a3a0b6a2634169e479cdc1c86a6d",
+        "size": 5910558,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7039,16 +7039,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
       "data": {
-        "checksum": "bb19fbd557ebe01c482bd41ffce159b5a11389856263634da8c46eee775f0e56",
-        "contents_checksum": "bc758d7667d295dcd918bc79d542c8109adf8808636db9517cb96e8fd21886a0",
-        "size": 8141513,
-        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20250801150402.tar.gz",
+        "checksum": "fc7639a892228b70de719bee4ae9839c63869af6c3f84ea60e258f911fccd512",
+        "contents_checksum": "7f2df2d0a19a0c83ab3ace0592c4b93bc3e8a3a0b6a2634169e479cdc1c86a6d",
+        "size": 5910561,
+        "source": "components/google-cloud-sdk-run-compose-windows-x86_64-20251024121634.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7073,8 +7073,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250801150402,
-        "version_string": "0.1.7"
+        "build_number": 20251024121634,
+        "version_string": "0.1.12"
       }
     },
     {
@@ -7318,15 +7318,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.2"
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "a80474de4508b7fd53c416ae8c8e51e374d87b4ccfe3518946e3e269106978ac",
-        "contents_checksum": "1c4795c122a3e420a7dc1a2917d0b63a7373b6df5ccb16d852919a6443a076b7",
-        "size": 12860099,
-        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20250822133333.tar.gz",
+        "checksum": "90c8a8f0edc4dece08ed6cbd666bd55d96c10cb7fbc67c9dad36e30467dfa92f",
+        "contents_checksum": "ff2c15df17853b9c5f7464bee92bd6c501f0d5120f0b5301abfad6ce9644b066",
+        "size": 12905524,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-arm-20250905141229.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7351,16 +7351,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "1.0.2"
+        "build_number": 20250905141229,
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "d78a7b9437a6e80d500f26722fe861f235585c74ceae28630ef26b6d95942ea2",
-        "contents_checksum": "fc14dd12a4ebfdd6e7f0f6fc73d82415496774baa122ca20e50404c43ac41bf7",
-        "size": 13161247,
-        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20250822133333.tar.gz",
+        "checksum": "4e3c31af78fbbf985ab6d186140860ccf071f971e8734f0fc77d85c0031c5620",
+        "contents_checksum": "2888d398226eed073f4dbf0b3553f2aeefbe0deb69a6eeb243f87f085f5a28d7",
+        "size": 13188019,
+        "source": "components/google-cloud-sdk-spanner-cli-darwin-x86_64-20250905141229.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7385,16 +7385,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "1.0.2"
+        "build_number": 20250905141229,
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "287c777f34171a7e2d13c03f2a6ee230b8aaebc19058b7d4c979d602904a61b9",
-        "contents_checksum": "f7f4efdb37badff5827b9ab7741a66fd3020b09cae1a23775a67042671134687",
-        "size": 12200497,
-        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20250822133333.tar.gz",
+        "checksum": "37f3cc472c0a586acffa737cc239306e4c467d4f306e0a7a3c6160990cfb053f",
+        "contents_checksum": "1d415ab3122554deb9cad17b350425aaa0e35e5542db790e30aa6c1977575335",
+        "size": 12244483,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-arm-20250905141229.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7419,16 +7419,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "1.0.2"
+        "build_number": 20250905141229,
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "48aa0d53ced699700fc0cbd06df325e351d57c6b84e703093670ce7d215813a6",
-        "contents_checksum": "0dc44ae1556d795050292fef72b1dd25925177e4e107d01d9dd25441349219e0",
-        "size": 13190167,
-        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20250822133333.tar.gz",
+        "checksum": "a0eaee28879bff56249b4d7083c9e8b7ff84d9685703aeb593629bcf0ca0ccd1",
+        "contents_checksum": "721db0b581c7382d41704515c8b2c717e162bcc57bb2082cd323d12df1e256b3",
+        "size": 13218437,
+        "source": "components/google-cloud-sdk-spanner-cli-linux-x86_64-20250905141229.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7453,16 +7453,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "1.0.2"
+        "build_number": 20250905141229,
+        "version_string": "1.0.3"
       }
     },
     {
       "data": {
-        "checksum": "e01aea1ac2389e2a32e305376d53fbd0500402d9959fe2db06084441affebc79",
-        "contents_checksum": "f98520c4bf8a26fa1f8f881ad0ee6e3bc1787b6e3aeb7e2b28d920c9025ef22e",
-        "size": 13353068,
-        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20250822133333.tar.gz",
+        "checksum": "1852f1e5cb882cc3fbbddc3e3bfba74a28da2adde6433df877f1e6dd4bd9fe2e",
+        "contents_checksum": "8920b11b6379694e7a928d314d21717731c26e8c2a9c8b51e8e72caa6411135f",
+        "size": 13393277,
+        "source": "components/google-cloud-sdk-spanner-cli-windows-x86_64-20250905141229.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7487,8 +7487,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250822133333,
-        "version_string": "1.0.2"
+        "build_number": 20250905141229,
+        "version_string": "1.0.3"
       }
     },
     {
@@ -7515,15 +7515,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.15.0"
+        "version_string": "3.17.0"
       }
     },
     {
       "data": {
-        "checksum": "bb135090c8c191434faa52528b88a729707f3c1d930040dd70bc126163fafc03",
-        "contents_checksum": "ae46c822e2484dc18ba0b478020999b3335632679bd43b0e9a7f742b289e2344",
-        "size": 30835273,
-        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20250829143545.tar.gz",
+        "checksum": "6e651beba63806100ccedf673765b07dcb906d19b940870d4902b6eef0f770ec",
+        "contents_checksum": "9ac2594447806359be297a986019d2bd0ce2b80b315c2f0338b41ec6f197de86",
+        "size": 30846184,
+        "source": "components/google-cloud-sdk-spanner-migration-tool-linux-x86_64-20251017124533.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7548,8 +7548,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "3.15.0"
+        "build_number": 20251017124533,
+        "version_string": "3.17.0"
       }
     },
     {
@@ -7813,10 +7813,10 @@
     },
     {
       "data": {
-        "checksum": "c289b9b64fab6bd1eafccbe02ce90b12a789d8c1c5fa27ca7e58578507daec16",
-        "contents_checksum": "3dcc5f876d713bb620c9bde3ef766837430eb0ffe7de334b30fc12b2b9483a8b",
-        "size": 60188760,
-        "source": "components/google-cloud-sdk-tests-20250829143545.tar.gz",
+        "checksum": "bd99d9997855a6681d3b75d9b5585d8f6cecc14fa46a3693cad81b3cba332335",
+        "contents_checksum": "a59a59f08e67bcae2680351c08c9e6392a1e187e9e78f46fc8e1e0a0bcae426a",
+        "size": 61499316,
+        "source": "components/google-cloud-sdk-tests-20251117224618.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -7834,8 +7834,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20250829143545,
-        "version_string": "2025.08.29"
+        "build_number": 20251117224618,
+        "version_string": "2025.11.17"
       }
     }
   ],
@@ -7854,11 +7854,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20250829143545,
+  "revision": 20251117224618,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "537.0.0"
+  "version": "548.0.0"
 }
diff --git a/pkgs/by-name/go/google-cloud-sdk/data.nix b/pkgs/by-name/go/google-cloud-sdk/data.nix
index a25696b75c3e..db6cc6641baf 100644
--- a/pkgs/by-name/go/google-cloud-sdk/data.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/data.nix
@@ -1,27 +1,27 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "537.0.0";
+  version = "548.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-linux-x86_64.tar.gz";
-      sha256 = "08221f1alz5ss5fvqdj30k7c98l15gkzidhgj2fhlw5xwi7dp3cn";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-548.0.0-linux-x86_64.tar.gz";
+      sha256 = "15d0hnw8ihff75ppciilmhvjidsgma4pyr1hi3bd1bgyrqm86m8b";
     };
     x86_64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-darwin-x86_64.tar.gz";
-      sha256 = "0my8vbdyf4iy7qry8vzhb0wmzlbqz7h891rw3vzhjcrksaa4xahn";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-548.0.0-darwin-x86_64.tar.gz";
+      sha256 = "1hbzbanr0dlll02xg484hr8z05s2jzg7n4yigvykdbx3gvi0fkmz";
     };
     aarch64-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-linux-arm.tar.gz";
-      sha256 = "16zj9xx3mgldz0a9l45pw2l0gwkb9vfdv7s93v81pmz2jx5hd0d6";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-548.0.0-linux-arm.tar.gz";
+      sha256 = "0b19h83lp5gz4dl1gb2hcj00587p37ijwjfhz8qsyl40kvdapd4n";
     };
     aarch64-darwin = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-darwin-arm.tar.gz";
-      sha256 = "0h5ldp6gw7mk7m9jljl1lvvz7sxkrssyy0w3zag5c1lbb7fb9r60";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-548.0.0-darwin-arm.tar.gz";
+      sha256 = "1s1dnw3ia1vaamc1inl3iwpczi175q2pfnd7zysw8m53xrc2651x";
     };
     i686-linux = {
-      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-537.0.0-linux-x86.tar.gz";
-      sha256 = "0sgnnspjhsk4ydkq7x7gcnw19dbf66cq1rrwr0r1r97953k8rhvj";
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-548.0.0-linux-x86.tar.gz";
+      sha256 = "1a8d02lf3zxmw8szjkq8hj6dqxx9zg4xw9mrsblpfzl8k874m794";
     };
   };
 }
