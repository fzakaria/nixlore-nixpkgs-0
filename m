From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nxwitness-client: 6.0.3.40736 -> 6.0.6.41837
Date: Fri, 28 Nov 2025 09:48:11 +0000
Message-ID: <465895.patch.a9ca5fcf6633@nixpkgs.nixlore.dev>
In-Reply-To: <465895@nixpkgs.nixlore.dev>
References: <465895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465895/commits/a9ca5fcf663395c0328db7feec089e33e1345d20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4b535522a6df85cbd984346380b5e05aec0e6e9c)
---
 pkgs/by-name/nx/nxwitness-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
index 3087b24c8ac0..e34b7081d4d9 100644
--- a/pkgs/by-name/nx/nxwitness-client/package.nix
+++ b/pkgs/by-name/nx/nxwitness-client/package.nix
@@ -23,8 +23,8 @@
   xcbutilwm,
 }:
 let
-  version = "6.0.3";
-  build = "40736";
+  version = "6.0.6";
+  build = "41837";
 
   buildInputs = [
     glib
@@ -67,7 +67,7 @@ let
 
     src = fetchurl {
       url = "https://updates.networkoptix.com/default/${build}/linux/nxwitness-client-${finalAttrs.version}-linux_x64.deb";
-      hash = "sha256-flOTNKklovpvtFDWE64clL3Jk1cmT4SVgs1NQZZaXpc=";
+      hash = "sha256-qp3frZqVr6nJonUrcyM2xIliWkwf4aSge3oyWkrzzSs=";
     };
 
     nativeBuildInputs = [
