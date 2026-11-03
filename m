From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: 0-unstable-2026-10-27 -> 0-unstable-2026-11-03
Date: Tue, 03 Nov 2026 15:22:55 +0000
Message-ID: <582719.patch.a8e968979f39@nixpkgs.nixlore.dev>
In-Reply-To: <582719@nixpkgs.nixlore.dev>
References: <582719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582719/commits/a8e968979f3971ec764c53c065ca4998c54bdca7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/hydra/compare/132d6cf9005217e046010ec194665d41a16df81b...12053f31df077f9d1bbcb2c5907aaf2b69b52ff2
---
 pkgs/by-name/hy/hydra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index d3e2aea2fe1e..023355466007 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -45,13 +45,13 @@ let
   # Keep in sync with the nix input of https://github.com/NixOS/hydra/blob/master/flake.nix
   nixComponents = nixVersions.nixComponents_2_35;
 
-  version = "0-unstable-2026-10-27";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "NixOS";
     repo = "hydra";
-    rev = "132d6cf9005217e046010ec194665d41a16df81b";
-    hash = "sha256-+n9jWST6Vp/Ni1yNxVwcZD7n79kSlld/Aw/k1sYBhNU=";
+    rev = "12053f31df077f9d1bbcb2c5907aaf2b69b52ff2";
+    hash = "sha256-eAb1+rQFFxrtQwrghAFV0DISMh0rRQZ40at2ohAk4Gc=";
   };
 
   nix-perl = callPackage ./nix-perl.nix {
