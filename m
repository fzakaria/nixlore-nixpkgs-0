From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed: 1.9.0 -> 1.9.3
Date: Thu, 12 Feb 2026 15:28:34 +0000
Message-ID: <489820.patch.1a3e65d6365f@nixpkgs.nixlore.dev>
In-Reply-To: <489820@nixpkgs.nixlore.dev>
References: <489820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489820/commits/1a3e65d6365f44fddea556da27f5d3365ead5281
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix       |   6 +-
 pkgs/by-name/go/gopeed/pubspec.lock.json | 182 ++++++++++++-----------
 2 files changed, 99 insertions(+), 89 deletions(-)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index 527cf0124410..80f446205c2f 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -9,13 +9,13 @@
 }:
 
 let
-  version = "1.9.0";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     owner = "GopeedLab";
     repo = "gopeed";
     tag = "v${version}";
-    hash = "sha256-kLWhAQfzqZ9/THYeU/W4YOJYfMnqoTbyobC2P9YYddI=";
+    hash = "sha256-a/q02UKNa2324XK5f0gF6Wh4qmBmPDcYA35VWup54/4=";
   };
 
   metaCommon = {
@@ -30,7 +30,7 @@ let
     inherit version src;
     pname = "libgopeed";
 
-    vendorHash = "sha256-XTVFqKn0JeOC/QFns0GhIYqu1FB+eFg6bgIi4G7Lw1o=";
+    vendorHash = "sha256-Vk6/ns7Jk6STBGMKov+iOX4n1GscXDScXB0khfN0Cq0=";
 
     buildPhase = ''
       runHook preBuild
diff --git a/pkgs/by-name/go/gopeed/pubspec.lock.json b/pkgs/by-name/go/gopeed/pubspec.lock.json
index 690da75ee6d7..ae4591882c0f 100644
--- a/pkgs/by-name/go/gopeed/pubspec.lock.json
+++ b/pkgs/by-name/go/gopeed/pubspec.lock.json
@@ -10,16 +10,6 @@
       "source": "hosted",
       "version": "67.0.0"
     },
-    "after_layout": {
-      "dependency": "transitive",
-      "description": {
-        "name": "after_layout",
-        "sha256": "95a1cb2ca1464f44f14769329fbf15987d20ab6c88f8fc5d359bd362be625f29",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.0"
-    },
     "analyzer": {
       "dependency": "transitive",
       "description": {
@@ -30,16 +20,6 @@
       "source": "hosted",
       "version": "6.4.1"
     },
-    "animations": {
-      "dependency": "transitive",
-      "description": {
-        "name": "animations",
-        "sha256": "d3d6dcfb218225bbe68e87ccf6378bbb2e32a94900722c5f81611dad089911cb",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.11"
-    },
     "app_links": {
       "dependency": "direct main",
       "description": {
@@ -214,11 +194,11 @@
       "dependency": "transitive",
       "description": {
         "name": "characters",
-        "sha256": "f71061c654a3380576a52b451dd5532377954cf9dbd272a78fc8479606670803",
+        "sha256": "faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "1.4.1"
     },
     "checkable_treeview": {
       "dependency": "direct main",
@@ -290,26 +270,6 @@
       "source": "hosted",
       "version": "0.0.2"
     },
-    "context_menus": {
-      "dependency": "direct main",
-      "description": {
-        "name": "context_menus",
-        "sha256": "3b4f846a7a7dcb8cc76bb0c8c1b3915501f5f7370c524e3aa00ab4cc048f08db",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.0"
-    },
-    "contextmenu_plus": {
-      "dependency": "direct main",
-      "description": {
-        "name": "contextmenu_plus",
-        "sha256": "c4c3a11633ba98b6e325e80942cd6ca29269b246e307b0a43514ae4f9c8bcc7f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.1"
-    },
     "convert": {
       "dependency": "transitive",
       "description": {
@@ -370,6 +330,16 @@
       "source": "hosted",
       "version": "2.3.6"
     },
+    "dbus": {
+      "dependency": "transitive",
+      "description": {
+        "name": "dbus",
+        "sha256": "d0c98dcd4f5169878b6cf8f6e0a52403a9dff371a3e2f019697accbf6f44a270",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.12"
+    },
     "desktop_drop": {
       "dependency": "direct main",
       "description": {
@@ -490,22 +460,22 @@
       "source": "hosted",
       "version": "1.1.1"
     },
-    "fluent_ui": {
-      "dependency": "direct main",
-      "description": {
-        "name": "fluent_ui",
-        "sha256": "e7804bf3bbb3ecf9e77d5498181dc36375f5ca736ccfb3862fea17c50050eb89",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.9.2"
-    },
     "flutter": {
       "dependency": "direct main",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
+    "flutter_context_menu": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_context_menu",
+        "sha256": "e8f2cd13ef5e3320e35b27b3f7de278d9fc6b3f9c328cc16cd90784fb66d1054",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.4.1"
+    },
     "flutter_foreground_task": {
       "dependency": "direct main",
       "description": {
@@ -546,12 +516,62 @@
       "source": "hosted",
       "version": "2.0.3"
     },
+    "flutter_local_notifications": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_local_notifications",
+        "sha256": "2b50e938a275e1ad77352d6a25e25770f4130baa61eaf02de7a9a884680954ad",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "20.1.0"
+    },
+    "flutter_local_notifications_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_local_notifications_linux",
+        "sha256": "dce0116868cedd2cdf768af0365fc37ff1cbef7c02c4f51d0587482e625868d0",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "7.0.0"
+    },
+    "flutter_local_notifications_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_local_notifications_platform_interface",
+        "sha256": "23de31678a48c084169d7ae95866df9de5c9d2a44be3e5915a2ff067aeeba899",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "10.0.0"
+    },
+    "flutter_local_notifications_windows": {
+      "dependency": "transitive",
+      "description": {
+        "name": "flutter_local_notifications_windows",
+        "sha256": "e97a1a3016512437d9c0b12fae7d1491c3c7b9aa7f03a69b974308840656b02a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.1"
+    },
     "flutter_localizations": {
       "dependency": "direct main",
       "description": "flutter",
       "source": "sdk",
       "version": "0.0.0"
     },
+    "flutter_markdown_plus": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_markdown_plus",
+        "sha256": "039177906850278e8fb1cd364115ee0a46281135932fa8ecea8455522166d2de",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.7"
+    },
     "flutter_plugin_android_lifecycle": {
       "dependency": "transitive",
       "description": {
@@ -895,35 +915,35 @@
       "source": "hosted",
       "version": "1.3.0"
     },
-    "matcher": {
+    "markdown": {
       "dependency": "transitive",
       "description": {
-        "name": "matcher",
-        "sha256": "dc58c723c3c24bf8d3e2d3ad3f2f9d7bd9cf43ec6feaa64181775e60190153f2",
+        "name": "markdown",
+        "sha256": "935e23e1ff3bc02d390bad4d4be001208ee92cc217cb5b5a6c19bc14aaa318c1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.17"
+      "version": "7.3.0"
     },
-    "material_color_utilities": {
+    "matcher": {
       "dependency": "transitive",
       "description": {
-        "name": "material_color_utilities",
-        "sha256": "f7142bb1154231d7ea5f96bc7bde4bda2a0945d2806bb11670e30b850d56bdec",
+        "name": "matcher",
+        "sha256": "12956d0ad8390bbcc63ca2e1469c0619946ccb52809807067a7020d57e647aa6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.1"
+      "version": "0.12.18"
     },
-    "math_expressions": {
+    "material_color_utilities": {
       "dependency": "transitive",
       "description": {
-        "name": "math_expressions",
-        "sha256": "e32d803d758ace61cc6c4bdfed1226ff60a6a23646b35685670d28b5616139f8",
+        "name": "material_color_utilities",
+        "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.0"
+      "version": "0.13.0"
     },
     "menu_base": {
       "dependency": "transitive",
@@ -1256,16 +1276,6 @@
       "source": "hosted",
       "version": "3.2.2"
     },
-    "recase": {
-      "dependency": "transitive",
-      "description": {
-        "name": "recase",
-        "sha256": "e4eb4ec2dcdee52dcf99cb4ceabaffc631d7424ee55e56f280bc039737f89213",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.1.0"
-    },
     "rounded_loading_button_plus": {
       "dependency": "direct main",
       "description": {
@@ -1296,16 +1306,6 @@
       "source": "hosted",
       "version": "0.1.9"
     },
-    "scroll_pos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "scroll_pos",
-        "sha256": "cebf602b2dd939de6832bb902ffefb574608d1b84f420b82b381a4007d3c1e1b",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.0"
-    },
     "share_handler": {
       "dependency": "direct main",
       "description": {
@@ -1576,11 +1576,21 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
+        "sha256": "93167629bfc610f71560ab9312acdda4959de4df6fac7492c89ff0d3886f6636",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.9"
+    },
+    "timezone": {
+      "dependency": "transitive",
+      "description": {
+        "name": "timezone",
+        "sha256": "dd14a3b83cfd7cb19e7888f1cbc20f258b8d71b54c06f79ac585f14093a287d1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.7"
+      "version": "0.10.1"
     },
     "timing": {
       "dependency": "transitive",
