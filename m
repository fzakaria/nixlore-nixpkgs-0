From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.compiler.ghc9142: 9.14.1.20261110 -> 9.14.2
Date: Tue, 01 Dec 2026 17:46:04 +0000
Message-ID: <596200.patch.07b69bc94408@nixpkgs.nixlore.dev>
In-Reply-To: <596200@nixpkgs.nixlore.dev>
References: <596200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596200/commits/07b69bc944080d2b6ad3c4d18b2771adc5b9e189
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 430380ad1fa39963432df714bc25e3fd5e5e28c4)
---
 pkgs/development/compilers/ghc/9.14.2.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.14.2.nix b/pkgs/development/compilers/ghc/9.14.2.nix
index 18ee454d487b..c5232cd03d0f 100644
--- a/pkgs/development/compilers/ghc/9.14.2.nix
+++ b/pkgs/development/compilers/ghc/9.14.2.nix
@@ -1,5 +1,4 @@
 import ./common-hadrian.nix {
-  url = "https://downloads.haskell.org/ghc/9.14.2-rc3/ghc-9.14.1.20261110-src.tar.xz";
-  version = "9.14.1.20261110";
-  sha256 = "4ca6887c737423038d890330529968ba671bdbe7b7d0c539c5760ddb0cd32450";
+  version = "9.14.2";
+  sha256 = "1cefc8d44479043590e2a1d6d7693f71ba6a77fa99df0e0530717a0fe370c7b4";
 }
