From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Revert "rhine: use unstable"
Date: Wed, 17 Jun 2026 00:46:39 +0000
Message-ID: <532513.patch.28229e80751c@nixpkgs.nixlore.dev>
In-Reply-To: <532513@nixpkgs.nixlore.dev>
References: <532513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532513/commits/28229e80751cc8e21cb62a08e76a666f304fb2a9
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 84aa0a4905792e025b7ea58ff5510be2e7a43fbe.
---
 pkgs/by-name/rh/rhine/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
index 22fb6c290f2d..5f89e4861755 100644
--- a/pkgs/by-name/rh/rhine/package.nix
+++ b/pkgs/by-name/rh/rhine/package.nix
@@ -50,12 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     "${finalAttrs.deps}"
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version"
-      "unstable"
-    ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Window manager for river supporting multiple layouts and awesome animations";
