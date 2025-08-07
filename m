From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim[-unwrapped]: 0.11.2 -> 0.11.3
Date: Thu, 07 Aug 2025 20:29:53 +0000
Message-ID: <431835.patch.80f3bfeffed8@nixpkgs.nixlore.dev>
In-Reply-To: <431835@nixpkgs.nixlore.dev>
References: <431835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431835/commits/80f3bfeffed8d7f03adc0d72ce7922349d66c197
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/neovim/neovim/compare/refs/tags/v0.11.2...refs/tags/v0.11.3

Changelog: https://github.com/neovim/neovim/releases/tag/v0.11.3
(cherry picked from commit 126da6686679a2eb9e598c945e930facc840a26e)
---
 pkgs/by-name/ne/neovim-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 2bf333d3d6b7..56fa25d308aa 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (
   in
   {
     pname = "neovim-unwrapped";
-    version = "0.11.2";
+    version = "0.11.3";
 
     __structuredAttrs = true;
 
@@ -103,7 +103,7 @@ stdenv.mkDerivation (
       owner = "neovim";
       repo = "neovim";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-sNunEdIFrSMqYaNg0hbrSXALRQXxFkdDOl/hhX1L1WA=";
+      hash = "sha256-B/An+SiRWC3Ea0T/sEk8aNBS1Ab9OENx/l4Z3nn8xE4=";
     };
 
     patches = [
