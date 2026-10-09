From: "Simon" <175155691+Simon-Weij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: update inomish
Date: Fri, 09 Oct 2026 14:14:19 +0000
Message-ID: <572138.patch.bcfdd8836b0c@nixpkgs.nixlore.dev>
In-Reply-To: <572138@nixpkgs.nixlore.dev>
References: <572138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572138/commits/bcfdd8836b0c3c8eeeb301d22f0f6d954cf7b6a5
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 10 +++++-----
 pkgs/by-name/co/concord-tui/package.nix |  2 +-
 pkgs/by-name/lu/lufus/package.nix       |  2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44e6466a4f63..5ef49446e5ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12337,6 +12337,11 @@
     name = "Silvan Mosberger";
     keys = [ { fingerprint = "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170"; } ];
   };
+  inomish = {
+    name = "Simon";
+    github = "inomish";
+    githubId = 175155691;
+  };
   insipx = {
     email = "github@andrewplaza.dev";
     github = "insipx";
@@ -26902,11 +26907,6 @@
     github = "Simarra";
     githubId = 14372987;
   };
-  Simon-Weij = {
-    name = "Simon";
-    github = "Simon-Weij";
-    githubId = 175155691;
-  };
   simonchatts = {
     email = "code@chatts.net";
     github = "simonchatts";
diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 5d12e3b00b45..43d4af1224b8 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/chojs23/concord";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      Simon-Weij
+      inomish
       neo
       Br1ght0ne
     ];
diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index 5bb509796517..200011a73dc1 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -67,7 +67,7 @@ python313Packages.buildPythonApplication (finalAttrs: {
     description = "A rufus clone written in py and designed to work with linux";
     homepage = "https://github.com/Hogjects/Lufus";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Simon-Weij ];
+    maintainers = with lib.maintainers; [ inomish ];
     platforms = lib.platforms.linux;
     mainProgram = "lufus";
   };
