From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyright: 1.1.414 -> 1.1.415
Date: Thu, 19 Nov 2026 08:49:06 +0000
Message-ID: <590284.patch.a489b2a3f016@nixpkgs.nixlore.dev>
In-Reply-To: <590284@nixpkgs.nixlore.dev>
References: <590284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590284/commits/a489b2a3f016e028908264a9c36db28a650a2fd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyright/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyright/package.nix b/pkgs/by-name/py/pyright/package.nix
index e21dc5a183b1..4940045637bc 100644
--- a/pkgs/by-name/py/pyright/package.nix
+++ b/pkgs/by-name/py/pyright/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pyright";
-  version = "1.1.414";
+  version = "1.1.415";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Microsoft";
     repo = "pyright";
     tag = finalAttrs.version;
-    hash = "sha256-rNlRQSkKgIGcHje1YonWsX5oXAAmFxfwq3aA1R5p7HA=";
+    hash = "sha256-C8JTkD2Co4sd7pzabBe45sWLgL/rowBpfGrHgxVXvLs=";
   };
 
   pnpmWorkspaces = [
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-FZl5XSiA0uEH3lZxOxzLpD0ZY8vmZuxLIxAxh7kqPKo=";
+    hash = "sha256-juei/EB2z5h2t1l2aocxuWY8WLfh/gxNKDI5ZB3h9PM=";
   };
 
   nativeBuildInputs = [
