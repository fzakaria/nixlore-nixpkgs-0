From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 1.1.4.3 -> 1.1.4.4
Date: Fri, 19 Sep 2025 11:18:52 +0000
Message-ID: <444312.patch.4a1293dab776@nixpkgs.nixlore.dev>
In-Reply-To: <444312@nixpkgs.nixlore.dev>
References: <444312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444312/commits/4a1293dab7762b72d5a301cd927aad216dad5684
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piliplus/git-hashes.json   |  3 +-
 pkgs/by-name/pi/piliplus/package.nix       |  6 +--
 pkgs/by-name/pi/piliplus/pubspec.lock.json | 49 +++++++---------------
 3 files changed, 20 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index 858bd20fc8ed..d4929bd9b9dc 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -6,6 +6,7 @@
   "floating": "sha256-TJ2i3hTOQ4euHWr+lfQU44L3vVehmWVdZuAzNyVaEfA=",
   "flutter_sortable_wrap": "sha256-Qj9Lzh+pJy+vHznGt5M3xwoJtaVtt00fxm4JJXL4bFI=",
   "material_design_icons_flutter": "sha256-KMwjnzJJj8nemCqUCSwYafPOwTYbtoHNenxstocJtz4=",
-  "media_kit_video": "sha256-RI2ddJLY/CyQ7OHvfZI/ysQPytUpbv9gxdJftzx8owc=",
+  "media_kit_libs_android_video": "sha256-o5qsqJe4TjOhwtgnc20Ga1y4IyxdhC/VmeAsFMDoHuo=",
+  "media_kit_video": "sha256-TPYmT5Muv98wuZUO9evd40uIWp/XDk0+GIfEgd/m4mg=",
   "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE="
 }
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index 807951316789..6b772cc1d0ea 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -11,8 +11,8 @@
 }:
 
 let
-  version = "1.1.4.3";
-  rev = "fc6f51787ba0f1aa45afd494d3c5524f908d8631";
+  version = "1.1.4.4";
+  rev = "f0f52246777f2640025048f561e908cf1d3c3ead";
 
   description = "Third-party Bilibili client developed in Flutter";
 in
@@ -29,7 +29,7 @@ flutter335.buildFlutterApplication.override
       owner = "bggRGjQaUbCoE";
       repo = "PiliPlus";
       inherit rev;
-      hash = "sha256-jlbMKFShqrdGlVAutRSUVY+rGP/Sy7e454jahRRHkJk=";
+      hash = "sha256-5ISSlYMbP0SaSP0SLIHXC3VRXrVZ78kfl07ekgzFhNA=";
     };
 
     # Disable update check.
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index 00c9960a60b6..49c381ab8e1e 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -265,11 +265,11 @@
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "ba95c961bafcd8686d1cf63be864eb59447e795e124d98d6a27d91fcd13602fb",
+        "sha256": "1b3b173f3379c8f941446267868548b6fc67e9134d81f4842eb98bb729451359",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.11.1"
+      "version": "8.11.2"
     },
     "cached_network_image": {
       "dependency": "direct main",
@@ -644,16 +644,6 @@
       "source": "git",
       "version": "6.2.1"
     },
-    "fading_edge_scrollview": {
-      "dependency": "direct overridden",
-      "description": {
-        "name": "fading_edge_scrollview",
-        "sha256": "1f84fe3ea8e251d00d5735e27502a6a250e4aa3d3b330d3fdcb475af741464ef",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.1.1"
-    },
     "fake_async": {
       "dependency": "transitive",
       "description": {
@@ -738,11 +728,11 @@
       "dependency": "direct main",
       "description": {
         "name": "fl_chart",
-        "sha256": "577aeac8ca414c25333334d7c4bb246775234c0e44b38b10a82b559dd4d764e7",
+        "sha256": "d3f82f4a38e33ba23d05a08ff304d7d8b22d2a59a5503f20bd802966e915db89",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.1.0"
     },
     "flex_seed_scheme": {
       "dependency": "direct main",
@@ -962,11 +952,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_svg",
-        "sha256": "cd57f7969b4679317c17af6fd16ee233c1e60a82ed209d8a475c54fd6fd6f845",
+        "sha256": "b9c2ad5872518a27507ab432d1fb97e8813b05f0fc693f9d40fad06d073e0678",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.2.1"
     },
     "flutter_test": {
       "dependency": "direct dev",
@@ -1442,13 +1432,14 @@
       "version": "1.1.11"
     },
     "media_kit_libs_android_video": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "media_kit_libs_android_video",
-        "sha256": "adff9b571b8ead0867f9f91070f8df39562078c0eb3371d88b9029a2d547d7b7",
-        "url": "https://pub.dev"
+        "path": "libs/android/media_kit_libs_android_video",
+        "ref": "version_1.2.5",
+        "resolved-ref": "f89452bc27af26324a83961c8286d4f41432a5f9",
+        "url": "https://github.com/My-Responsitories/media-kit.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "1.3.7"
     },
     "media_kit_libs_ios_video": {
@@ -1502,7 +1493,7 @@
       "version": "1.0.11"
     },
     "media_kit_native_event_loop": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
         "name": "media_kit_native_event_loop",
         "sha256": "7d82e3b3e9ded5c35c3146c5ba1da3118d1dd8ac3435bac7f29f458181471b40",
@@ -1516,7 +1507,7 @@
       "description": {
         "path": "media_kit_video",
         "ref": "version_1.2.5",
-        "resolved-ref": "4785f3223ff04d86b1644ab114e3960723ddf7cd",
+        "resolved-ref": "c4655bfb4bf81b6bb450d252184da20e2fbba292",
         "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
       },
       "source": "git",
@@ -2458,16 +2449,6 @@
       "source": "hosted",
       "version": "15.0.2"
     },
-    "volume_controller": {
-      "dependency": "transitive",
-      "description": {
-        "name": "volume_controller",
-        "sha256": "c71d4c62631305df63b72da79089e078af2659649301807fa746088f365cb48e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.8"
-    },
     "wakelock_plus": {
       "dependency": "direct main",
       "description": {
@@ -2602,6 +2583,6 @@
   },
   "sdks": {
     "dart": ">=3.9.0 <4.0.0",
-    "flutter": ">=3.35.2"
+    "flutter": ">=3.35.3"
   }
 }
