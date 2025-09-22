From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] haskell.compiler.ghc9{4,63}: let krank ignore issue ref in patch
Date: Mon, 22 Sep 2025 12:32:50 +0000
Message-ID: <445213.patch.c4b2ed56e944@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/c4b2ed56e944ba0da882d394c5b91cf7a63759e4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a historical issue that we no longer need workarounds for with
recent GHC versions.
---
 pkgs/development/compilers/ghc/docs-sphinx-7.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/docs-sphinx-7.patch b/pkgs/development/compilers/ghc/docs-sphinx-7.patch
index 49fa45d1b9a2..d1321c421492 100644
--- a/pkgs/development/compilers/ghc/docs-sphinx-7.patch
+++ b/pkgs/development/compilers/ghc/docs-sphinx-7.patch
@@ -1,6 +1,6 @@
 Fix build of docs after sphinx update.
 https://github.com/sphinx-doc/sphinx/pull/11381
-https://gitlab.haskell.org/ghc/ghc/-/issues/24129
+https://gitlab.haskell.org/ghc/ghc/-/issues/24129 krank:ignore-line
 --- a/docs/users_guide/rtd-theme/layout.html
 +++ b/docs/users_guide/rtd-theme/layout.html
 @@ -67 +67 @@
