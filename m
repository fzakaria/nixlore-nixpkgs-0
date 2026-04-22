From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-unwrapped: 0.12.1 -> 0.12.2
Date: Wed, 22 Apr 2026 16:03:16 +0000
Message-ID: <512445.patch.d2d2a54feda4@nixpkgs.nixlore.dev>
In-Reply-To: <512445@nixpkgs.nixlore.dev>
References: <512445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512445/commits/d2d2a54feda4ed28a9b714921aa5468f6f7c6d42
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/neovim/neovim/releases/tag/v0.12.2
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 693d34d9d909..83941c29a9d7 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "neovim-unwrapped";
-    version = "0.12.1";
+    version = "0.12.2";
 
     __structuredAttrs = true;
 
@@ -113,7 +113,7 @@ stdenv.mkDerivation (
       owner = "neovim";
       repo = "neovim";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-cbFM5TKGmhEDsdhMvGzMyn0Js0MJwdMwXDkzQcdw/TM=";
+      hash = "sha256-V+jZiNv0SvG/GOOUPzmBkOQGrnrN3UW2BY2n9NxP2Eg=";
     };
 
     strictDeps = true;
