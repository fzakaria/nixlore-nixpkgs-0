From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 2.2.0.2 -> 2.2.1
Date: Sat, 21 Nov 2026 05:04:56 +0000
Message-ID: <591161.patch.fbee0c606215@nixpkgs.nixlore.dev>
In-Reply-To: <591161@nixpkgs.nixlore.dev>
References: <591161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591161/commits/fbee0c606215fb281523f6866c6341aefec91c46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piliplus/git-hashes.json   |   8 +-
 pkgs/by-name/pi/piliplus/package.nix       |   2 +-
 pkgs/by-name/pi/piliplus/pubspec.lock.json | 168 ++++++++++-----------
 pkgs/by-name/pi/piliplus/src-info.json     |   8 +-
 4 files changed, 93 insertions(+), 93 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index a48e6f1542a9..e2c7092b787c 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -1,17 +1,17 @@
 {
   "audio_service": "sha256-BIcWJweiioTVjUjskj8VwoEhO9oWNYRvpScZTvFU/9k=",
+  "audio_service_mpris": "sha256-g+RP5iCXAyjTLs9xqfFS5Qa+SAMm9alYRuGmoRuEN20=",
   "audio_session": "sha256-9k8a7j8TJmxSl44KfXuUTBFgX71jXV4E9HdV+wTyJLg=",
   "cached_network_image_ce": "sha256-/E03G8UmQoPCyCT/upWirsQ0ul4KspDIeAPICX1yawA=",
   "cached_network_image_platform_interface_ce": "sha256-/E03G8UmQoPCyCT/upWirsQ0ul4KspDIeAPICX1yawA=",
-  "canvas_danmaku": "sha256-IVIhIzK49yFqIT6MDo4KIzI3fEs8GfwvtiLcHd109ko=",
+  "canvas_danmaku": "sha256-PMm/gtQc8ZNDgp5mFrVGnF6KF7L6Uio/Qr2sncUkcSc=",
   "catcher_2": "sha256-CQ2l8iB+/YCrMtEZhCgsUmCl/C1buAj696PQ7KdIGQo=",
-  "chat_bottom_container": "sha256-QnNfpuL5AX46Q/XIZP7xtn2sIXKT65IRqOYq36QU524=",
-  "dlna_dart": "sha256-I1mDwDKCuIG12tgZlml1+NJT0J8oW/NvvUA/4s585LU=",
+  "chat_bottom_container": "sha256-d2vY20yyuTraHegr4JE9pHo5EvvtkyHxhJZO3PguIo0=",
   "extended_nested_scroll_view": "sha256-HZ4NJbkSBhvNet4i8ZtOI1ThBgWx+I17Dd/UbSERZkk=",
   "flutter_html": "sha256-+AsTeOCEVWSCHm9o+3igt1xVFNaDFycJsqbF6c59RWY=",
   "flutter_inappwebview_android": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
   "flutter_inappwebview_windows": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
-  "flutter_smart_dialog": "sha256-9B6YeziiIC1bJlr+1ydz7tyYJFbfYYuDTKw85B+CK9o=",
+  "flutter_smart_dialog": "sha256-cLCjQofYAIutsvZv5nIsW+SFWX3K5koZJuvlIx3Ilnc=",
   "flutter_sortable_wrap": "sha256-bDlCD33ZMDj2OmgvXE/eq3NYGDsiJMg23+YYkPQvBYA=",
   "font_awesome_flutter": "sha256-EcrAmglNHxm16gWTi4nYbTfKx0CCprllIyvlvYlz8wY=",
   "get": "sha256-FUrFaVizlm8atBMRWCtWiKchyZ60hpLK1jEJzo7I2Cs=",
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index ed43e5c9a72c..3c40dea48cbf 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -19,7 +19,7 @@ let
   flutter = flutter347;
   srcInfo = lib.importJSON ./src-info.json;
   description = "Third-party Bilibili client developed in Flutter";
-  version = "2.2.0.2";
+  version = "2.2.1";
 in
 flutter.buildFlutterApplication {
   pname = "piliplus";
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index b12c6932e572..cea892c4361e 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -24,11 +24,11 @@
       "dependency": "transitive",
       "description": {
         "name": "android_file_picker",
-        "sha256": "868183c959e754e915954d8074c20cfa4cfdb4684b35ecc08378437be1a542d8",
+        "sha256": "e7e02f9bab7e014e5b47e4cef135a8f5c66f5c14fd90986e415e758f6a1762e1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.1.6"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -54,11 +54,11 @@
       "dependency": "transitive",
       "description": {
         "name": "app_links_linux",
-        "sha256": "9ccb5802085a1e57bb07b6256fd1d61a78c7ec104944d4965e62938b4fefd9cb",
+        "sha256": "734aa57a2f65d1b35c3643384ccfbe668730157a08479bfa488e10a9da847853",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4"
+      "version": "1.0.5"
     },
     "app_links_platform_interface": {
       "dependency": "transitive",
@@ -84,11 +84,11 @@
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "de5ac590b8155e4e676088d714bd41ea620449a6adc0f7950c5073874b287ddb",
+        "sha256": "2fda90592c0afd219c5e285618a98da835cd10df38372666093d25dfe457a2d0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.6.0"
+      "version": "4.7.1"
     },
     "args": {
       "dependency": "transitive",
@@ -134,12 +134,13 @@
     "audio_service_mpris": {
       "dependency": "direct main",
       "description": {
-        "name": "audio_service_mpris",
-        "sha256": "c30403539b027a6331ac5e2031d00046d7a0a5a0df88cd70665ed509cc1e6903",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "piliplus",
+        "resolved-ref": "9a60ad52c7102c82dc919bfd082f17fd8e7b62d7",
+        "url": "https://github.com/Tobiichi-Origuchi/audio-service-mpris.git"
       },
-      "source": "hosted",
-      "version": "1.0.0-beta.2"
+      "source": "git",
+      "version": "1.0.0-beta.3"
     },
     "audio_service_platform_interface": {
       "dependency": "transitive",
@@ -299,7 +300,7 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "275046d8647a6a26cba1d0dadb9e28688cb3dbf1",
+        "resolved-ref": "435063d093bdc0dde70616a2c30552411c9e13e0",
         "url": "https://github.com/bggRGjQaUbCoE/canvas_danmaku.git"
       },
       "source": "git",
@@ -331,11 +332,11 @@
       "description": {
         "path": "packages/chat_bottom_container",
         "ref": "dev",
-        "resolved-ref": "a39a5b2a0d108c33608fabd054ea97334d21ad6f",
+        "resolved-ref": "8a04b5fff08ac1267c59eec35d2299dca04fe92b",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_chat_packages.git"
       },
       "source": "git",
-      "version": "0.5.2"
+      "version": "0.5.4"
     },
     "checked_yaml": {
       "dependency": "transitive",
@@ -381,21 +382,21 @@
       "dependency": "transitive",
       "description": {
         "name": "cnativeapi",
-        "sha256": "15c23cf1713a98ceba66d1068e9470621a47e10429c843884ad70ad3600071be",
+        "sha256": "c43703998995e132b0656d2b8a95ed2bedc6b22ccee2c827bcdc075e0330e319",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.7"
+      "version": "0.5.10"
     },
     "code_assets": {
       "dependency": "transitive",
       "description": {
         "name": "code_assets",
-        "sha256": "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57",
+        "sha256": "1ef22a0be3af9370bd9481ac76db114db92bfe75d5ca2b2d7bc911764478a4d9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.2.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -481,11 +482,11 @@
       "dependency": "direct main",
       "description": {
         "name": "cupertino_ui",
-        "sha256": "e003b87afde18cb396ec15928c7894063d64af04462c68df9a1404c461316dd2",
+        "sha256": "369e39a1c5c030a6212589c3da1809920b1c2cfade7b02aade7695bfa4b88c3a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.5"
+      "version": "1.1.6"
     },
     "dart_style": {
       "dependency": "transitive",
@@ -560,13 +561,12 @@
     "dlna_dart": {
       "dependency": "direct main",
       "description": {
-        "path": ".",
-        "ref": "master",
-        "resolved-ref": "fe347512768400a4309dd73269f104ba65668f07",
-        "url": "https://github.com/suconghou/dlna-dart.git"
+        "name": "dlna_dart",
+        "sha256": "9518eb36fa6b24eb1c237baa98c4c6d1a39e5a100b1a9d47651271ea7311413f",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "0.1.1"
+      "source": "hosted",
+      "version": "0.1.2"
     },
     "dynamic_color": {
       "dependency": "direct main",
@@ -663,31 +663,31 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "c64036857780d7125f011d543f89eedcb5df61da473668bace4eee9ab875284d",
+        "sha256": "079dc46b753abbddb7f77cd87e6ed9ecc62902580707514568321bdf8e050a86",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.3.2"
+      "version": "13.3.3"
     },
     "file_picker_darwin": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_darwin",
-        "sha256": "daeb0219f6279c73eb9c63ae9a566beef04ae13d59b8feba0be2a7f3b258d3d4",
+        "sha256": "b7d3a6bd26a18c503d29070fc2d7b26fbfe918d08a6bcd984b6e806ff5ad923f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.5.1"
     },
     "file_picker_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_picker_linux",
-        "sha256": "eb00de71b123e91d3c61f389a05b8cc90f9cbe7e4c88da30ebe2f0442b281b61",
+        "sha256": "9215ee8c672508cdd9a325202669f849e1baac883658626b3abed5d7777e6a4b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.3"
+      "version": "2.0.4"
     },
     "file_picker_platform_interface": {
       "dependency": "transitive",
@@ -703,11 +703,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_picker_web",
-        "sha256": "a2288008280aabe371aff029466b3405e60838e0a1d714767488c59b926c8b8c",
+        "sha256": "50749a6da2984fc29609e102ad4d80fd1d07e6895150f8e4922086167d9d45d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.2.0"
+      "version": "4.2.1"
     },
     "file_selector_linux": {
       "dependency": "transitive",
@@ -763,11 +763,11 @@
       "dependency": "direct main",
       "description": {
         "name": "fl_chart",
-        "sha256": "5ed69b8be550c6276c8f0bc25c09704fb061018ed1b1681867ad18fcf477e7b7",
+        "sha256": "9f11b0b87a6b1843f5ca666ade4a62c08da1a6b7f9efeb91bb2c6f3fa6e31a9a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.0"
+      "version": "1.3.1"
     },
     "flex_seed_scheme": {
       "dependency": "direct main",
@@ -939,11 +939,11 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "5a1be84314e8c53efa3b7324cd8dc535fefe931a",
+        "resolved-ref": "2991ccd510b2eebfea5f394a289737b184dac74a",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_smart_dialog.git"
       },
       "source": "git",
-      "version": "5.3.0"
+      "version": "5.3.1"
     },
     "flutter_sortable_wrap": {
       "dependency": "direct main",
@@ -970,11 +970,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "100c19dcc4ff60083e95a44a6f44f3a1bb887d353c5d86f6a9b688aa3cb46236",
+        "sha256": "455a22036f8d1b7c74f53283c8644d6af2f6f7c9ec72c7b06a2ff70fb3954a54",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.3.2"
+      "version": "2.4.0"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -1044,11 +1044,11 @@
       "dependency": "direct main",
       "description": {
         "name": "hive_ce",
-        "sha256": "8b6eea82b06a7e2bb298a6a279139c45838b82491a66f3972bf609d48681392a",
+        "sha256": "c2692c07b780d5eaec78c4f9317e9bfbb952700ef60bfdbca9e52c496300b967",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.22.0"
+      "version": "2.23.3"
     },
     "hooks": {
       "dependency": "transitive",
@@ -1114,41 +1114,41 @@
       "dependency": "transitive",
       "description": {
         "name": "image",
-        "sha256": "89ed75b2f8231fe676808c5564f9590d728024ded7ac782a7ed8474f1c95b72a",
+        "sha256": "19d2aafa92672df0edf30303c1aa82e6c74ef4e7cdc8676198ecbf5693941de0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.12.0"
+      "version": "4.13.0"
     },
     "image_cropper": {
       "dependency": "direct main",
       "description": {
         "name": "image_cropper",
-        "sha256": "95782c9068ff09b95a5ece6a2b5fb31b18d8e544d79ebfa7bdafc08df39b3440",
+        "sha256": "4fb175bb30130389331a406da82e5c9bd31a866585cbb1e11e6e21a7e24b0ef2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "12.2.1"
+      "version": "13.0.0"
     },
     "image_cropper_for_web": {
       "dependency": "transitive",
       "description": {
         "name": "image_cropper_for_web",
-        "sha256": "e09749714bc24c4e3b31fbafa2e5b7229b0ff23e8b14d4ba44bd723b77611a0f",
+        "sha256": "ad4be36317d5aab9fddf4b99e4d316c06bcf75155f76d18cb814522de2b393d4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.0"
+      "version": "8.0.1"
     },
     "image_cropper_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "image_cropper_platform_interface",
-        "sha256": "886a30ec199362cdcc2fbb053b8e53347fbfb9dbbdaa94f9ff85622609f5e7ff",
+        "sha256": "4e4d874a7e71321d94fae45cb6ea5562043c828e3c71d4031b902301ff73c5ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.0.0"
+      "version": "9.0.0"
     },
     "image_picker": {
       "dependency": "direct main",
@@ -1184,11 +1184,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_ios",
-        "sha256": "b8f508306db2bf71141aba2de4ec13456338bf01e13f034bd2594f341a5f8eb2",
+        "sha256": "f4e5650a81b268af3886bc789216ff6d56bdfa79934f93f1a5a8a303b8f60f77",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+14"
+      "version": "0.8.13+15"
     },
     "image_picker_linux": {
       "dependency": "transitive",
@@ -1254,21 +1254,21 @@
       "dependency": "transitive",
       "description": {
         "name": "isolate_channel",
-        "sha256": "a9d3d620695bc984244dafae00b95e4319d6974b2d77f4b9e1eb4f2efe099094",
+        "sha256": "bd56e1bb2787bed914158c2696943dc7254732bfea2c207aafca6bc930580fd4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.1"
+      "version": "0.6.2"
     },
     "jni": {
       "dependency": "direct main",
       "description": {
         "name": "jni",
-        "sha256": "d8df6dab6847855512fe44dd9032b0bbe34dda7bf7597e41d30750879779813f",
+        "sha256": "2e91e6087291affd10b31b6c872f3e3ac7dc5d93b51b5ba485d930c8f08bde6c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.1"
+      "version": "1.1.2"
     },
     "jni_flutter": {
       "dependency": "transitive",
@@ -1445,11 +1445,11 @@
       "dependency": "direct main",
       "description": {
         "name": "material_ui",
-        "sha256": "feb289df1e5f9ed9522f9fe3d909432a7f7bc76943f16abad09f80a16cd25196",
+        "sha256": "474c135fd46b56ff1d35ca982155e8863d28fbc6464d1192acf4ee53a738680e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.9.0"
+      "version": "1.11.0"
     },
     "media_kit": {
       "dependency": "direct main",
@@ -1583,31 +1583,31 @@
       "dependency": "transitive",
       "description": {
         "name": "native_toolchain_c",
-        "sha256": "90eaad8059ebc2004a63810a4696ea9acdb02473e47ed3b6b3bafb100ac77e31",
+        "sha256": "120b6fc66acd8a5ddeaeb1e59b78836bb3ec9919bd9d9dfb1e2401985710c2c0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.19.5"
+      "version": "0.19.6"
     },
     "nativeapi": {
       "dependency": "direct main",
       "description": {
         "name": "nativeapi",
-        "sha256": "c6155e67d3565b6b36947c376b420f84f0939ce893a2d2a0cf6108441df6dd2e",
+        "sha256": "118045bb549cb6fabad472a3a22a537e7310bbf20097350f5027808b4a5853ce",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.7"
+      "version": "0.5.10"
     },
     "nativeapi_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "nativeapi_flutter",
-        "sha256": "ddde55e8460e744ae30f51dfdbed4bac2d9f53bcafe71acf595539b5eff87871",
+        "sha256": "357a405c69212f5157da1bd3be183a53c2b841d0de0eb51f4a3947913712aec4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.7"
+      "version": "0.5.10"
     },
     "nm": {
       "dependency": "direct main",
@@ -1623,11 +1623,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "5c80c2ad6e2c0397de5db38c6d653e69616a3397e13aa7633bf39eb668f2041b",
+        "sha256": "c965d264fd4b0b4dd402dce9d049b70656bf98d3ca108b9bc55d2544ceadbe5e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.6.2"
+      "version": "9.6.4"
     },
     "octo_image": {
       "dependency": "transitive",
@@ -2014,21 +2014,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "33b38b07d9ac7d16aff0426c61418752fd3e7a8c7dc8be786c875d6ce673b002",
+        "sha256": "137dedccacb394b8f470d6c9b435ffc3d33faaa6ce2949c4f54a61007d64396d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "2.5.5"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "4e396ac6f8751ab7d2d6e27f22f32c8350b07006028d534f5221503382f1fa69",
+        "sha256": "89435cb71ecb1ad1bf29ef73a381f871a06f433d4182b7e2ba7243b02b2c544b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.1"
+      "version": "2.6.2"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -2161,11 +2161,11 @@
       "dependency": "direct main",
       "description": {
         "name": "synchronized",
-        "sha256": "b3d516dbd3757ff2a458735e4f6cbac9ff261f576f6e87bcb17feabb39e657c5",
+        "sha256": "a77637ebe1460f3b48cac89a790d2eb634f0a8593cab0d3f340c6db174ba9b94",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.5.0"
+      "version": "3.6.1+1"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2191,11 +2191,11 @@
       "dependency": "direct main",
       "description": {
         "name": "tray_manager",
-        "sha256": "bc433331d714919a8d40b6575c084be78de56dbe2327c11ce995fca4ec51bbff",
+        "sha256": "30c67f4f27a9b2ad56606b369b75256fd9ef25851b66788597d4df3fbbfa536a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.2"
+      "version": "0.8.3"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -2321,21 +2321,21 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "82885f6ac633044e7a4e4d8d745724a67aa0dc50af5d8a81ec29379f63c29035",
+        "sha256": "06081e4f2d8f17c306aa58989520694b463ad411bc7c7b93e76afa3e41ca17ac",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.6"
+      "version": "1.3.1"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_codec",
-        "sha256": "99fd9fbd34d9f9a32efd7b6a6aae14125d8237b10403b422a6a6dfeac2806146",
+        "sha256": "023f3afd1b08d040406e7ccc324f5173c04762a59e374f29d04cef00a4940742",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.13"
+      "version": "1.2.0"
     },
     "vector_graphics_compiler": {
       "dependency": "transitive",
@@ -2442,21 +2442,21 @@
       "dependency": "direct main",
       "description": {
         "name": "webview_all_linux",
-        "sha256": "323defb2cb47fb895128901fa28bfe90181a24b27dafec39549690489ca7b178",
+        "sha256": "5ed68a90df7aac70d0ab31e6dce7c2eb1057a3182ab02bca113a134e4d8735f4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.10"
+      "version": "1.5.0"
     },
     "webview_platform_interface": {
       "dependency": "direct main",
       "description": {
         "name": "webview_platform_interface",
-        "sha256": "942a83228679c16e8aabb9fff1e3dbc6fdf842517d0f566699f10a567b681b9a",
+        "sha256": "28ab96929ac123a1afc5d2b23efac6756298b1a21c6d095e08a1976e75246ce9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.10"
+      "version": "1.5.0"
     },
     "win32": {
       "dependency": "direct main",
@@ -2492,11 +2492,11 @@
       "dependency": "transitive",
       "description": {
         "name": "windows_file_picker",
-        "sha256": "18452aa293de3b6961c6d05b0e71b4be7bb90c67635abdd3aa5c4e75dd875072",
+        "sha256": "cd1be37ada0abcfaa55bddb7410e8515844e35cd77669c35d9a28a15722299d8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.0.2"
     },
     "xdg_directories": {
       "dependency": "transitive",
diff --git a/pkgs/by-name/pi/piliplus/src-info.json b/pkgs/by-name/pi/piliplus/src-info.json
index 821e29aa9f93..5e8754215796 100644
--- a/pkgs/by-name/pi/piliplus/src-info.json
+++ b/pkgs/by-name/pi/piliplus/src-info.json
@@ -1,6 +1,6 @@
 {
-  "rev": "d9e9626f1a3f89cd9ca85e18f61aaba02634e12a",
-  "revCount": 5598,
-  "commitDate": 1793691286,
-  "hash": "sha256-UuJ3kmYqXGZ9HOii1oCvecm12SNwjrnpOzvhnETSihA="
+  "rev": "217fb54f51f6764176319bbdedab2a7522d75401",
+  "revCount": 5655,
+  "commitDate": 1794643483,
+  "hash": "sha256-IhW0TKDf7Pfr7zD65SEF3eXzKwrkvBLX+7XhWEyiyD8="
 }
