From: "Sophie D" <commits@scd31.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: rename scd31 to n3tcat
Date: Fri, 02 Oct 2026 11:56:30 +0000
Message-ID: <569417.patch.97c109d92479@nixpkgs.nixlore.dev>
In-Reply-To: <569417@nixpkgs.nixlore.dev>
References: <569417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569417/commits/97c109d92479a7b94c2d532cdd417eb9920a40b8
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 10 +++++-----
 pkgs/by-name/ti/tile-downloader/package.nix |  2 +-
 pkgs/by-name/ws/wsjtz/package.nix           |  2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5c2967be25ec..56625951d877 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20256,6 +20256,11 @@
     matrix = "@neoney:matrix.org";
     keys = [ { fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298"; } ];
   };
+  n3tcat = {
+    name = "Sophie Cat";
+    github = "scd31";
+    githubId = 57571338;
+  };
   n3tshift = {
     email = "n3tshift@tilde.pink";
     github = "n3tshift";
@@ -26111,11 +26116,6 @@
     githubId = 13556969;
     name = "Scandiravian";
   };
-  scd31 = {
-    name = "scd31";
-    github = "scd31";
-    githubId = 57571338;
-  };
   SchahinRohani = {
     email = "schahin@rouhanizadeh.de";
     github = "SchahinRohani";
diff --git a/pkgs/by-name/ti/tile-downloader/package.nix b/pkgs/by-name/ti/tile-downloader/package.nix
index 6bd03ea45222..234f81266238 100644
--- a/pkgs/by-name/ti/tile-downloader/package.nix
+++ b/pkgs/by-name/ti/tile-downloader/package.nix
@@ -41,6 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "tile-downloader";
     homepage = "https://gitlab.scd31.com/stephen/tile-downloader";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ scd31 ];
+    maintainers = with lib.maintainers; [ n3tcat ];
   };
 })
diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index 46cb703b9ee4..8868dcb6d9ee 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -32,7 +32,7 @@ wsjtx.overrideAttrs (
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [
         Cryolitia
-        scd31
+        n3tcat
       ];
       mainProgram = "wsjtz";
     };
