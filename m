From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ibm-plex: 0-unstable-2026-07-30 -> 0-unstable-2026-11-18
Date: Fri, 20 Nov 2026 10:00:49 +0000
Message-ID: <590790.patch.c4caeabc4716@nixpkgs.nixlore.dev>
In-Reply-To: <590790@nixpkgs.nixlore.dev>
References: <590790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590790/commits/c4caeabc47162d3b897f18d597e7b780219a8629
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR: https://github.com/IBM/plex/pull/730

ibm-plex.sans: 1.1.0 -> 1.3.6
Release: https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans%401.3.6

ibm-plex.sans-variable: 0.2.0 -> 0.3.1
Release: https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-condensed%400.3.1

ibm-plex.sans-condensed: 2.0.0 -> 2.3.1
Release: https://github.com/IBM/plex/releases/tag/%40ibm%2Fplex-sans-condensed%402.3.1
---
 pkgs/by-name/ib/ibm-plex/fonts.nix   | 18 +++++++++---------
 pkgs/by-name/ib/ibm-plex/package.nix |  2 +-
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ib/ibm-plex/fonts.nix b/pkgs/by-name/ib/ibm-plex/fonts.nix
index e04be5477272..0fa7b4cf476b 100644
--- a/pkgs/by-name/ib/ibm-plex/fonts.nix
+++ b/pkgs/by-name/ib/ibm-plex/fonts.nix
@@ -19,10 +19,10 @@
     version = "1.0.0";
   };
   sans = {
-    hash = "sha256-mK+8GGl2ugF2+fS6yd3p5NWPHHcKEJWiShDS3lihOlI=";
+    hash = "sha256-E8vHnrJvMmk3bl0FH/9HVV2mLH35AuDuS3kiWTjDdNw=";
     name = "IBM Plex Sans";
-    url = "https://github.com/IBM/plex/releases/download/@ibm/plex-sans@1.1.0/ibm-plex-sans.zip";
-    version = "1.1.0";
+    url = "https://github.com/IBM/plex/releases/download/%40ibm/plex-sans%401.3.6/ibm-plex-sans.zip";
+    version = "1.3.6";
   };
   sans-arabic = {
     hash = "sha256-qi4k7kMLftIuq87idyxq46FOD6QYycdG6j3zJmu8mhI=";
@@ -31,10 +31,10 @@
     version = "1.1.0";
   };
   sans-condensed = {
-    hash = "sha256-prqyJIPs+UpQxFTbn/eAfsG/jKwQTOO72fZNzAtXUWg=";
+    hash = "sha256-DbMy5oZjPkjrGl3CMP2gH93ydvNIgJnxRzx3H8yAYTw=";
     name = "IBM Plex Sans Condensed";
-    url = "https://github.com/IBM/plex/releases/download/@ibm/plex-sans-condensed@2.0.0/ibm-plex-sans-condensed.zip";
-    version = "2.0.0";
+    url = "https://github.com/IBM/plex/releases/download/%40ibm/plex-sans-condensed%402.3.1/ibm-plex-sans-condensed.zip";
+    version = "2.3.1";
   };
   sans-devanagari = {
     hash = "sha256-K57OVqcH5r9tZx8NFEoz1P3xpUooqpF7xxJzNmnObwE=";
@@ -85,10 +85,10 @@
     version = "1.1.0";
   };
   sans-variable = {
-    hash = "sha256-W45wPOmmP4KuJ3TVes2x0n25KgyDzX48ce1lQrjAXpw=";
+    hash = "sha256-LKDQTrStJ9GdV2hZ0byBPHkfbD5MDgmzQjsIh+eCWIg=";
     name = "IBM Plex Sans (Variable)";
-    url = "https://github.com/IBM/plex/releases/download/@ibm/plex-sans-variable@0.2.0/plex-sans-variable.zip";
-    version = "0.2.0";
+    url = "https://github.com/IBM/plex/releases/download/%40ibm/plex-sans-condensed%400.3.1/ibm-plex-sans-variable.zip";
+    version = "0.3.1";
   };
   serif = {
     hash = "sha256-PO9KxV4K3a7fB4fR/i7LSf0mhK4I2eUDMsbSYWDQcb4=";
diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
index 638b964e02bc..19d4f58b45a8 100644
--- a/pkgs/by-name/ib/ibm-plex/package.nix
+++ b/pkgs/by-name/ib/ibm-plex/package.nix
@@ -62,7 +62,7 @@ in
 assert lib.assertMsg (unknownFamilies == [ ]) "Unknown font(s): ${toString unknownFamilies}";
 symlinkJoin {
   pname = "ibm-plex";
-  version = "0-unstable-2026-07-30";
+  version = "0-unstable-2026-11-18";
   paths = lib.attrValues fontDerivations;
   passthru = fontDerivations // {
     updateScript = ./update.py;
