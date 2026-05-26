From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butterfly: 2.5.1 -> 2.5.2
Date: Tue, 26 May 2026 02:34:01 +0000
Message-ID: <524283.patch.69517a811da1@nixpkgs.nixlore.dev>
In-Reply-To: <524283@nixpkgs.nixlore.dev>
References: <524283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524283/commits/69517a811da14311a69f53e4042fa281912db7ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/butterfly/git-hashes.json   |  16 +--
 pkgs/by-name/bu/butterfly/package.nix       |   4 +-
 pkgs/by-name/bu/butterfly/pubspec.lock.json | 150 ++++++++++----------
 3 files changed, 85 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/bu/butterfly/git-hashes.json b/pkgs/by-name/bu/butterfly/git-hashes.json
index ee8cc2faf54e..fcb3bc133c46 100644
--- a/pkgs/by-name/bu/butterfly/git-hashes.json
+++ b/pkgs/by-name/bu/butterfly/git-hashes.json
@@ -1,14 +1,14 @@
 {
   "dart_leap": "sha256-oO5851cIdrW/asgOePxvwUgjn1XchkH9CKJUruvlLYI=",
   "irondash_engine_context": "sha256-SaF2vZUEbamhLotu3XQhCGrDZDk9S/vQ8TGPkvJXVkw=",
-  "keybinder": "sha256-hZJ44EQIWNtSIsE4XKBt9AZ0CgMSIIVDS24ISHZyiDg=",
-  "lw_file_system": "sha256-n/7kBRVdQUPdnLCxSn554wllSYqbCHWgVYYB0V5T9YQ=",
-  "lw_file_system_api": "sha256-ygzhAiXwcLgCtqgNrPQFwLGYtGOH9WUZqLwbyW6mq4w=",
+  "keybinder": "sha256-gJL+Om5lKg4jnUK26g1S6bOdL5DQrpUyVkTGdQUVn0I=",
+  "lw_file_system": "sha256-tg0j8YImwE4sBsG9sKgqgy3Qups/4PG90S0MKmYVc0A=",
+  "lw_file_system_api": "sha256-OeMNGl7IOqehoVl7Hl7D7pKayrt8dpEr/w/iqHLFHMI=",
   "lw_sysapi": "sha256-jlAVgZ7OokfoxGqXNPSbVww7GsRsayzc7eYm7aIYrKE=",
-  "material_leap": "sha256-QZ2SDNpXWAX8UnLbjTgKaPGYQ6UoqQsV7UyPcYWMJxw=",
-  "networker": "sha256-0leCfD2orfatqmbBvlPLtAjy42L9Ug8G6Grj6XlhUa8=",
-  "networker_crypto": "sha256-AA8WAn4wyt/GXIPgkNrjitqmaiDW39VBKvJzoj6akms=",
-  "networker_socket": "sha256-wz6Kr/XCgQYFkMPlbVftNqGbRuGIKjRTteadGCCxT1w=",
+  "material_leap": "sha256-e9b5F1i7tiyKtE+2AgWG6eSA/OCc6HAHtC5CdxlRuIc=",
+  "networker": "sha256-+mZjq6rdmc9e1TXY5N4g29bBLC2NFhB0NlRTBMcyBWU=",
+  "networker_crypto": "sha256-GEQUfVl0ivG5jtIj/2i/+6VLEudpcOOR7iHfNPkrJx8=",
+  "networker_socket": "sha256-GEQUfVl0ivG5jtIj/2i/+6VLEudpcOOR7iHfNPkrJx8=",
   "super_native_extensions": "sha256-Bs83FAguu1qDnbSxXc5W2IMyAZ8pNUAh5wuu6amLKQ4=",
-  "swamp_api": "sha256-4KBgNmrwfq7VsNKcczTaG1qokFxuYfEC8H55fkV8HsM="
+  "swamp_api": "sha256-YZhRSevfGpyV7F2dL34waca7OyzG4a7BcQekz3uJa2Q="
 }
diff --git a/pkgs/by-name/bu/butterfly/package.nix b/pkgs/by-name/bu/butterfly/package.nix
index 12402887fac0..dad7fab2442b 100644
--- a/pkgs/by-name/bu/butterfly/package.nix
+++ b/pkgs/by-name/bu/butterfly/package.nix
@@ -10,13 +10,13 @@
 }:
 
 let
-  version = "2.5.1";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "LinwoodDev";
     repo = "Butterfly";
     tag = "v${version}";
-    hash = "sha256-XyBiEXL/hLKwsV/Lc5SFaeqHlJxGgwET0PIy2Bu8t4A=";
+    hash = "sha256-BJOLUFxXAbby5x7LllTSgHH5RGFc6bDtwaf13TcLXfs=";
   };
 in
 flutter341.buildFlutterApplication {
diff --git a/pkgs/by-name/bu/butterfly/pubspec.lock.json b/pkgs/by-name/bu/butterfly/pubspec.lock.json
index cf44fa6357d3..6d79600646d6 100644
--- a/pkgs/by-name/bu/butterfly/pubspec.lock.json
+++ b/pkgs/by-name/bu/butterfly/pubspec.lock.json
@@ -84,11 +84,11 @@
       "dependency": "transitive",
       "description": {
         "name": "bloc",
-        "sha256": "a48653a82055a900b88cd35f92429f068c5a8057ae9b136d197b3d56c57efb81",
+        "sha256": "e03b235924e4f509c27b5d6b2f949200e0a91149a9818b4f65eeb56662b75413",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.2.0"
+      "version": "9.2.1"
     },
     "bloc_concurrency": {
       "dependency": "direct main",
@@ -114,11 +114,11 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "aadd943f4f8cc946882c954c187e6115a84c98c81ad1d9c6cbf0895a8c85da9c",
+        "sha256": "a156715e7cd728130c592f30552575908aae5b100005fbc1f0fb16b3c03a3d10",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.5"
+      "version": "4.0.6"
     },
     "build_config": {
       "dependency": "transitive",
@@ -144,11 +144,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "22fdcc3cfeb9d974d7408718c4be15ec5e9b1b350088f3a6c88f154e74dd700d",
+        "sha256": "1523ce62448ebac2c15a8ba5fbad8acac169788658a7dd2a1c2d9c2a9318b9a6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.14.1"
+      "version": "2.15.0"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -164,11 +164,11 @@
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "0730c18c770d05636a8f945c32a4d7d81cb6e0f0148c8db4ad12e7748f7e49af",
+        "sha256": "34e4067d30ce212937df995f03b69992eea683539ceeac7f679a1f1eba055b56",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.5"
+      "version": "8.12.6"
     },
     "butterfly_api": {
       "dependency": "direct main",
@@ -177,7 +177,7 @@
         "relative": true
       },
       "source": "path",
-      "version": "2.5.1"
+      "version": "2.5.2"
     },
     "camera": {
       "dependency": "direct main",
@@ -622,31 +622,31 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "da922f2aab2d733db7e011a6bcc4a825b844892d4edd6df83ff156b09a9b2e40",
+        "sha256": "d2a6ac2df7353f5ca47eb159a5407c1dba7ec48ca0e02dc38c9ff4d29447b261",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.0.0"
+      "version": "10.3.0"
     },
     "flutter_secure_storage_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_darwin",
-        "sha256": "8878c25136a79def1668c75985e8e193d9d7d095453ec28730da0315dc69aee3",
+        "sha256": "82329fa5cdf343773b1b6897dea959105a29f092454259edff92f9f6637e8149",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.2.0"
+      "version": "0.3.2"
     },
     "flutter_secure_storage_linux": {
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_linux",
-        "sha256": "2b5c76dce569ab752d55a1cee6a2242bcc11fdba927078fb88c503f150767cda",
+        "sha256": "a5f35ddab43cf5c8215d2feb4ce1957851f28c5c37e6f04335066a0602087bf5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
+      "version": "3.0.1"
     },
     "flutter_secure_storage_platform_interface": {
       "dependency": "transitive",
@@ -662,11 +662,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_secure_storage_web",
-        "sha256": "6a1137df62b84b54261dca582c1c09ea72f4f9a4b2fcee21b025964132d5d0c3",
+        "sha256": "073a62b3aeb866ab4ce795f960413948e51e5a42a9b0c8333b6daf5bb3208a1c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.1.1"
     },
     "flutter_secure_storage_windows": {
       "dependency": "transitive",
@@ -682,11 +682,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "1ded017b39c8e15c8948ea855070a5ff8ff8b3d5e83f3446e02d6bb12add7ad9",
+        "sha256": "35882981abcbfb8c15b286f0cd690ff25bac12d95eff3e25ee207f37d4c42e7f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.4"
+      "version": "2.3.0"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -750,11 +750,11 @@
       "dependency": "direct main",
       "description": {
         "name": "go_router",
-        "sha256": "08b742eef4f71c9df5af543751cd0b7f1c679c4088488f4223ecaddc1a813b79",
+        "sha256": "92d8cee7c57dff0a6c409c05597b460002434eccf7424a712283225b3962d03f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "17.2.2"
+      "version": "17.2.3"
     },
     "graphs": {
       "dependency": "transitive",
@@ -830,11 +830,11 @@
       "dependency": "direct main",
       "description": {
         "name": "idb_shim",
-        "sha256": "86d4045b2ebf19748dfbd166e818406ed74db50e323eb661f9ddc7c9387f616b",
+        "sha256": "48be1c95f06c4b059d0f5b9888dc5d7384e4a9e4d71824ae2deeb1e1546c6c07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.9.0"
+      "version": "2.9.2"
     },
     "image": {
       "dependency": "direct main",
@@ -917,28 +917,28 @@
       "dependency": "direct main",
       "description": {
         "name": "json_annotation",
-        "sha256": "cb09e7dac6210041fad964ed7fbee004f14258b4eca4040f72d1234062ace4c8",
+        "sha256": "2a743920d81b7910627f68ee2c9ac1fc0bfee32b9fc3403587d7c6791ca12f80",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.11.0"
+      "version": "4.12.0"
     },
     "json_serializable": {
       "dependency": "direct dev",
       "description": {
         "name": "json_serializable",
-        "sha256": "fbcf404b03520e6e795f6b9b39badb2b788407dfc0a50cf39158a6ae1ca78925",
+        "sha256": "ffcd10cde35a93b2abbbcc26bd9971f4ca93763e8abe78d855e3c4177797e501",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.13.1"
+      "version": "6.14.0"
     },
     "keybinder": {
       "dependency": "direct main",
       "description": {
         "path": "packages/keybinder",
-        "ref": "e48fcdd3479eabbc02934553f041e97d8bc2e027",
-        "resolved-ref": "e48fcdd3479eabbc02934553f041e97d8bc2e027",
+        "ref": "ad904fd4f15fae6bed63728a387b29e1cf023ecf",
+        "resolved-ref": "ad904fd4f15fae6bed63728a387b29e1cf023ecf",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -998,8 +998,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/lw_file_system",
-        "ref": "714ce5ae0f042f35ec2f6add716dde87750e518e",
-        "resolved-ref": "714ce5ae0f042f35ec2f6add716dde87750e518e",
+        "ref": "687c9a21fbb45fe33aff6872838183af71e3c9c7",
+        "resolved-ref": "687c9a21fbb45fe33aff6872838183af71e3c9c7",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1009,8 +1009,8 @@
       "dependency": "transitive",
       "description": {
         "path": "packages/lw_file_system_api",
-        "ref": "079bef71519abe06de8356236c9e2d7747da1e94",
-        "resolved-ref": "079bef71519abe06de8356236c9e2d7747da1e94",
+        "ref": "5fd8a282404929e54c36a25fd80e43ca3a85bc46",
+        "resolved-ref": "5fd8a282404929e54c36a25fd80e43ca3a85bc46",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1061,8 +1061,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/material_leap",
-        "ref": "53922908835218ca683c006a77d4c9e935674033",
-        "resolved-ref": "53922908835218ca683c006a77d4c9e935674033",
+        "ref": "d3eab604143cac40036985a0483d97e352812ee4",
+        "resolved-ref": "d3eab604143cac40036985a0483d97e352812ee4",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1152,8 +1152,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/networker/networker",
-        "ref": "54d35ef572172ac74d853d47af0140a89b36d714",
-        "resolved-ref": "54d35ef572172ac74d853d47af0140a89b36d714",
+        "ref": "4e2219e6b447edbd793a692116e41362ea0954c9",
+        "resolved-ref": "4e2219e6b447edbd793a692116e41362ea0954c9",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1163,8 +1163,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/networker/networker_crypto",
-        "ref": "12e0f6d0071deb7a68274dfc13f9e36360432eff",
-        "resolved-ref": "12e0f6d0071deb7a68274dfc13f9e36360432eff",
+        "ref": "db4a5c69a6928031155add4b42374be584b8e24a",
+        "resolved-ref": "db4a5c69a6928031155add4b42374be584b8e24a",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1174,8 +1174,8 @@
       "dependency": "direct main",
       "description": {
         "path": "packages/networker/networker_socket",
-        "ref": "1ab8146be49b208ba5890935561b93af71702858",
-        "resolved-ref": "1ab8146be49b208ba5890935561b93af71702858",
+        "ref": "db4a5c69a6928031155add4b42374be584b8e24a",
+        "resolved-ref": "db4a5c69a6928031155add4b42374be584b8e24a",
         "url": "https://github.com/LinwoodDev/dart_pkgs.git"
       },
       "source": "git",
@@ -1325,41 +1325,41 @@
       "dependency": "transitive",
       "description": {
         "name": "pdfium_dart",
-        "sha256": "f1683b9070ddc5c9189c6ee008c285791da66328ce1b882c7162d3393f3a4a74",
+        "sha256": "38602496f0c152df618ffe08c8bf983a8d73881f31a1b54a6da01140c3a4e342",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.3"
+      "version": "0.2.2"
     },
     "pdfium_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "pdfium_flutter",
-        "sha256": "0c8b7d5d11d20a1486eade599648e907067568955bd14a1b06de076a968b60a1",
+        "sha256": "97ccb5cf207b66ba5549f09047e935376d967c6311ec3c5314405d1d04569fd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.9"
+      "version": "0.2.1"
     },
     "pdfrx": {
       "dependency": "direct main",
       "description": {
         "name": "pdfrx",
-        "sha256": "e32e0c786528eec2b3c56b43f59ef1debce3a27c7accd862b95413f949afcfa9",
+        "sha256": "e32e1b6f32e92e3c144dec3e389f1dca989f5f28c3a1886fb114a50cf7db863c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.24"
+      "version": "2.4.1"
     },
     "pdfrx_engine": {
       "dependency": "transitive",
       "description": {
         "name": "pdfrx_engine",
-        "sha256": "a8914433d1f6188b903c53d36b9d7dc908bfa89131591a9db22f1a22470d3a48",
+        "sha256": "a201b11e13b6c729d731ddc96ce06394cce8503c39e4c7e9d2fa51b3e7b351a5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.9"
+      "version": "0.4.2"
     },
     "perfect_freehand": {
       "dependency": "direct main",
@@ -1595,11 +1595,11 @@
       "dependency": "transitive",
       "description": {
         "name": "sembast",
-        "sha256": "139cf71496105de32e7a08a4e3a1ead0f81c4a616ec9703ed07e8f0d10cdd505",
+        "sha256": "93654267ad36e72ef130ffc05970287f42955b40f07d0efd264e64f7215fa1de",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.8.6"
+      "version": "3.8.7"
     },
     "share_plus": {
       "dependency": "direct main",
@@ -1721,21 +1721,21 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "732792cfd197d2161a65bb029606a46e0a18ff30ef9e141a7a82172b05ea8ecd",
+        "sha256": "ec37cc0e6694374cbef59ed79685572c870a54ede6fa30a3e420feb3adffea02",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.2"
+      "version": "4.2.3"
     },
     "source_helper": {
       "dependency": "transitive",
       "description": {
         "name": "source_helper",
-        "sha256": "1d3b229b2934034fb2e691fbb3d53e0f75a4af7b1407f88425ed8f209bcb1b8f",
+        "sha256": "4227d54ceefd0bb8ca4c8fcb96e1719dc53f1ee1b6e2ca9d7a6069da160e4eae",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.11"
+      "version": "1.3.12"
     },
     "source_span": {
       "dependency": "transitive",
@@ -1812,12 +1812,12 @@
       "dependency": "direct main",
       "description": {
         "path": "api",
-        "ref": "88af0f2fe2a99e0cf121662f9fb87ed6deef7987",
-        "resolved-ref": "88af0f2fe2a99e0cf121662f9fb87ed6deef7987",
+        "ref": "49dcf870f0c0861b3422cae3ea8e037eacf48575",
+        "resolved-ref": "49dcf870f0c0861b3422cae3ea8e037eacf48575",
         "url": "https://github.com/LinwoodDev/Swamp.git"
       },
       "source": "git",
-      "version": "0.2.0"
+      "version": "0.1.1"
     },
     "sync_http": {
       "dependency": "transitive",
@@ -1843,21 +1843,21 @@
       "dependency": "direct main",
       "description": {
         "name": "talker",
-        "sha256": "c364edc0fbd6c648e1a78e6edd89cccd64df2150ca96d899ecd486b76c185042",
+        "sha256": "f1a14d623f1d1bec42bb3bb77674eb766ffe8d26e5f79af652d85cb097c3e757",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.16"
+      "version": "5.1.17"
     },
     "talker_bloc_logger": {
       "dependency": "direct main",
       "description": {
         "name": "talker_bloc_logger",
-        "sha256": "993820ae80c3b7c44c10f75929c56e0382a6cb432d5c3a2834a98e1ce0c900a7",
+        "sha256": "b799c899b89472e1b2030a97f56c2ce7dfa739f743f464774c89a2c4d7c61447",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.16"
+      "version": "5.1.17"
     },
     "talker_flutter": {
       "dependency": "direct main",
@@ -1873,11 +1873,11 @@
       "dependency": "transitive",
       "description": {
         "name": "talker_logger",
-        "sha256": "cea1b8283a28c2118a0b197057fc5beb5b0672c75e40a48725e5e452c0278ff3",
+        "sha256": "459205c3e571f97ecc6be6e1b1b7e6b97b853e78ea458894650be407596e3216",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.16"
+      "version": "5.1.17"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -1953,11 +1953,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "3bb000251e55d4a209aa0e2e563309dc9bb2befea2295fd0cec1f51760aac572",
+        "sha256": "17bc677f0b301615530dd1d67e0a9828cafa2d0b6b6eae4cd3679b7eac4a273c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.29"
+      "version": "6.3.30"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
@@ -2003,11 +2003,11 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_web",
-        "sha256": "d0412fcf4c6b31ecfdb7762359b7206ffba3bbffd396c6d9f9c4616ece476c1f",
+        "sha256": "85c81589622fbc87c1c683aaea164d3604a7777495a79d91e39ffcdec39ddb34",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.4.3"
     },
     "url_launcher_windows": {
       "dependency": "transitive",
@@ -2033,11 +2033,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "81da85e9ca8885ade47f9685b953cb098970d11be4821ac765580a6607ea4373",
+        "sha256": "2306c03da2ba81724afeb589c351ebbc0aa7d86005925be8f8735856dbe5e42d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.21"
+      "version": "1.2.2"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2053,11 +2053,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "5a88dd14c0954a5398af544651c7fb51b457a2a556949bfb25369b210ef73a74",
+        "sha256": "b9b3f391857781aa96acacef96066f2f49b4cd03cf9fce3ca4d8da2ef5ea129e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.2.3"
     },
     "vector_math": {
       "dependency": "transitive",
@@ -2073,11 +2073,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "046d3928e16fa4dc46e8350415661755ab759d9fc97fc21b5ab295f71e4f0499",
+        "sha256": "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.1.0"
+      "version": "15.2.0"
     },
     "watcher": {
       "dependency": "transitive",
@@ -2192,6 +2192,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": "3.41.7"
+    "flutter": "3.41.9"
   }
 }
