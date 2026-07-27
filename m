From: =?utf-8?q?C=C3=A9dric_Barreteau?= <cbarrete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buck2: add cbarrete as maintainer
Date: Mon, 27 Jul 2026 23:39:03 +0000
Message-ID: <546487.patch.f70d17722b4e@nixpkgs.nixlore.dev>
In-Reply-To: <546487@nixpkgs.nixlore.dev>
References: <546487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546487/commits/f70d17722b4e620295674a73d4984956799e31e3
X-GitHub-Login: cbarrete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove my unused Matrix handle.
---
 maintainers/maintainer-list.nix   | 1 -
 pkgs/by-name/bu/buck2/package.nix | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 014abcefb81b..c770a48511e9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4749,7 +4749,6 @@
   cbarrete = {
     github = "cbarrete";
     githubId = 62146989;
-    matrix = "@cedric:cbarrete.com";
     name = "Cédric Barreteau";
   };
   cbleslie = {
diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
index 3ac1d273c089..15f8fe17c24e 100644
--- a/pkgs/by-name/bu/buck2/package.nix
+++ b/pkgs/by-name/bu/buck2/package.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       lf-
       _9999years
+      cbarrete
     ];
     platforms = [
       "x86_64-linux"
