From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] haskell.compiler.ghc9142: 9.14.1-rc2 -> 9.14.2-rc3
Date: Sat, 21 Nov 2026 12:31:52 +0000
Message-ID: <591265.patch.4da6daa5fdd7@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/4da6daa5fdd765482b9e2a6527a12568b8ffca8e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Bouchard <guillaum.bouchard@gmail.com>
---
 pkgs/development/compilers/ghc/9.14.2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.14.2.nix b/pkgs/development/compilers/ghc/9.14.2.nix
index 377ffef8082c..18ee454d487b 100644
--- a/pkgs/development/compilers/ghc/9.14.2.nix
+++ b/pkgs/development/compilers/ghc/9.14.2.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  url = "https://downloads.haskell.org/~ghc/9.14.2-rc2/ghc-9.14.1.20260916-src.tar.xz";
-  version = "9.14.1.20260916";
-  sha256 = "a840ed12d17399963ed2aa0c67c58507a7a8d333fab52f43314edd789106b475";
+  url = "https://downloads.haskell.org/ghc/9.14.2-rc3/ghc-9.14.1.20261110-src.tar.xz";
+  version = "9.14.1.20261110";
+  sha256 = "4ca6887c737423038d890330529968ba671bdbe7b7d0c539c5760ddb0cd32450";
 }
