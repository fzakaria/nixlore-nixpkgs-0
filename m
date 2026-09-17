From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc9142: 9.14.1.20260728 -> 9.14.1.20260916
Date: Thu, 17 Sep 2026 10:29:15 +0000
Message-ID: <564165.patch.c7e98d6afe3a@nixpkgs.nixlore.dev>
In-Reply-To: <564165@nixpkgs.nixlore.dev>
References: <564165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564165/commits/c7e98d6afe3aa88edea8094f0c3067dffe1d4582
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haskell.org/ghc/blog/20260917-ghc-9.14.2-rc2-released.html
---
 pkgs/development/compilers/ghc/9.14.2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/9.14.2.nix b/pkgs/development/compilers/ghc/9.14.2.nix
index deb0c821068c..377ffef8082c 100644
--- a/pkgs/development/compilers/ghc/9.14.2.nix
+++ b/pkgs/development/compilers/ghc/9.14.2.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  url = "https://downloads.haskell.org/~ghc/9.14.2-rc1/ghc-9.14.1.20260728-src.tar.xz";
-  version = "9.14.1.20260728";
-  sha256 = "015543170af3ca4bf3b2c4112a207b4738be72243883cb0dbbe673bcc316a04f";
+  url = "https://downloads.haskell.org/~ghc/9.14.2-rc2/ghc-9.14.1.20260916-src.tar.xz";
+  version = "9.14.1.20260916";
+  sha256 = "a840ed12d17399963ed2aa0c67c58507a7a8d333fab52f43314edd789106b475";
 }
