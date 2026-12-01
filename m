From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell.compiler.ghc9142: 9.14.1-rc2 -> 9.14.2-rc3
Date: Tue, 01 Dec 2026 17:46:03 +0000
Message-ID: <596200.patch.440232eb1217@nixpkgs.nixlore.dev>
In-Reply-To: <596200@nixpkgs.nixlore.dev>
References: <596200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596200/commits/440232eb1217e91a70bc7e23f3593beb4ff8a72a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Guillaume Bouchard <guillaum.bouchard@gmail.com>
(cherry picked from commit 4da6daa5fdd765482b9e2a6527a12568b8ffca8e)
(cherry picked from commit 9762f89e3fcf2c8b0cd1d4315c236036c4144bca)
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
