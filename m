From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] haskell.compiler.ghc902Binary: let krank ignore informational issue ref
Date: Mon, 22 Sep 2025 12:32:56 +0000
Message-ID: <445213.patch.344c3ca02b8b@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/344c3ca02b8bf4a778fa784aa8c22fd2df55eb29
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/subopt.bash | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ghc/subopt.bash b/pkgs/development/compilers/ghc/subopt.bash
index 1f3d3a3ebdcc..0f3817fdeab1 100644
--- a/pkgs/development/compilers/ghc/subopt.bash
+++ b/pkgs/development/compilers/ghc/subopt.bash
@@ -14,8 +14,9 @@
 #
 # No attempt is made to support custom LLVM optimization flags, or the
 # undocumented flag to disable TBAA, or avoid
-# <https://gitlab.haskell.org/ghc/ghc/-/issues/23870>, as these are not
-# required to bootstrap GHC and at worst will produce an error message.
+# <https://gitlab.haskell.org/ghc/ghc/-/issues/23870> (krank:ignore-line),
+# as these are not required to bootstrap GHC and at worst will produce an
+# error message.
 #
 # It is called `subopt` to reflect the fact that it uses `opt(1)` as a
 # subprocess, and the fact that the GHC build system situation
