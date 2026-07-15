From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove redyf from packages
Date: Wed, 15 Jul 2026 22:26:57 +0000
Message-ID: <542388.patch.9db44383ead3@nixpkgs.nixlore.dev>
In-Reply-To: <542388@nixpkgs.nixlore.dev>
References: <542388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542388/commits/9db44383ead3fb0d6bd3d62e7ed77c000926dd8d
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine-bin/package.nix                   | 1 -
 pkgs/by-name/br/bruno/package.nix                        | 1 -
 pkgs/development/tools/language-servers/nixd/default.nix | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/by-name/af/affine-bin/package.nix b/pkgs/by-name/af/affine-bin/package.nix
index f2e33e1c83e4..f26a395c878e 100644
--- a/pkgs/by-name/af/affine-bin/package.nix
+++ b/pkgs/by-name/af/affine-bin/package.nix
@@ -43,7 +43,6 @@ stdenvNoCC.mkDerivation (
         license = lib.licenses.mit;
         maintainers = with lib.maintainers; [
           richar
-          redyf
           xiaoxiangmoe
         ];
         platforms = [
diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index f847d768e712..63153baf9f0f 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -197,7 +197,6 @@ buildNpmPackage rec {
       gepbird
       kashw2
       mattpolzin
-      redyf
       water-sucks
       starsep
     ];
diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index e1c25f8f2dc1..d2f27587f767 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -54,7 +54,6 @@ let
         inclyc
         Ruixi-rebirth
         aleksana
-        redyf
       ];
       platforms = lib.platforms.unix;
     };
