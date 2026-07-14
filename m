From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintaners: rename `iniw` to `wini` and update email
Date: Tue, 14 Jul 2026 01:58:40 +0000
Message-ID: <541657.patch.d42ebe9b0d33@nixpkgs.nixlore.dev>
In-Reply-To: <541657@nixpkgs.nixlore.dev>
References: <541657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541657/commits/d42ebe9b0d33792508d985162bc11ecb0e04e0e9
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 12 ++++++------
 pkgs/by-name/li/linear/package.nix     |  2 +-
 pkgs/by-name/re/reflex-app/package.nix |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7667360d7624..084fe0812f6a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11890,12 +11890,6 @@
     name = "Silvan Mosberger";
     keys = [ { fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170"; } ];
   };
-  iniw = {
-    email = "git@vini.cat";
-    github = "iniw";
-    githubId = 30220881;
-    name = "Vinicius Deolindo";
-  };
   insipx = {
     email = "github@andrewplaza.dev";
     github = "insipx";
@@ -30300,6 +30294,12 @@
     githubId = 22803888;
     name = "Lu Hongxu";
   };
+  wini = {
+    email = "dev@vini.cat";
+    github = "iniw";
+    githubId = 30220881;
+    name = "Vinicius Deolindo";
+  };
   winpat = {
     email = "patrickwinter@posteo.ch";
     github = "winpat";
diff --git a/pkgs/by-name/li/linear/package.nix b/pkgs/by-name/li/linear/package.nix
index f8a2122dd09e..c7052fffb023 100644
--- a/pkgs/by-name/li/linear/package.nix
+++ b/pkgs/by-name/li/linear/package.nix
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://linear.app/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
-      iniw
+      wini
       pradyuman
     ];
     platforms = lib.platforms.darwin;
diff --git a/pkgs/by-name/re/reflex-app/package.nix b/pkgs/by-name/re/reflex-app/package.nix
index 2a166e14e9cb..2a3519f751d0 100644
--- a/pkgs/by-name/re/reflex-app/package.nix
+++ b/pkgs/by-name/re/reflex-app/package.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Media key forwarder for Music and Spotify";
     homepage = "https://stuntsoftware.com/reflex/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ iniw ];
+    maintainers = with lib.maintainers; [ wini ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
