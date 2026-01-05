From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop stesie
Date: Mon, 05 Jan 2026 17:32:46 +0000
Message-ID: <477223.patch.012ec355bbb2@nixpkgs.nixlore.dev>
In-Reply-To: <477223@nixpkgs.nixlore.dev>
References: <477223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477223/commits/012ec355bbb2ddd141e6d0d9ea26aa8ac1b3f0dc
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/gn/gn/package.nix      | 1 -
 pkgs/by-name/ji/jid/package.nix     | 2 +-
 pkgs/by-name/qu/quickjs/package.nix | 4 +---
 4 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c972ea8a2618..1ebd20bfa067 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25179,12 +25179,6 @@
     githubId = 45735;
     keys = [ { fingerprint = "0AFE 77F7 474D 1596 EE55  7A29 1D9A 17DF D23D CB91"; } ];
   };
-  stesie = {
-    email = "stesie@brokenpipe.de";
-    github = "stesie";
-    githubId = 113068;
-    name = "Stefan Siegl";
-  };
   steve-chavez = {
     email = "stevechavezast@gmail.com";
     github = "steve-chavez";
diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 4aee8936d8fa..6f3d6a89d784 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      stesie
       marcin-serwin
       emilylange
     ];
diff --git a/pkgs/by-name/ji/jid/package.nix b/pkgs/by-name/ji/jid/package.nix
index f7af65b01f42..620bf539b2ea 100644
--- a/pkgs/by-name/ji/jid/package.nix
+++ b/pkgs/by-name/ji/jid/package.nix
@@ -39,6 +39,6 @@ buildGoModule rec {
     mainProgram = "jid";
     homepage = "https://github.com/simeji/jid";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ stesie ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/qu/quickjs/package.nix b/pkgs/by-name/qu/quickjs/package.nix
index 41e949c8c5bb..753362a301d6 100644
--- a/pkgs/by-name/qu/quickjs/package.nix
+++ b/pkgs/by-name/qu/quickjs/package.nix
@@ -118,9 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     '';
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      stesie
-    ];
+    maintainers = [ ];
     mainProgram = "qjs";
     platforms = lib.platforms.all;
   };
