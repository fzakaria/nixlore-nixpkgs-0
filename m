From: =?utf-8?q?C=C3=A9dric_Barreteau?= <cbarrete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buck2: add cbarrete as maintainer
Date: Tue, 28 Jul 2026 23:07:02 +0000
Message-ID: <546865.patch.8cb923ad5ba9@nixpkgs.nixlore.dev>
In-Reply-To: <546865@nixpkgs.nixlore.dev>
References: <546865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546865/commits/8cb923ad5ba9e7aa992caf59d26bda4e6157bb05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove my unused Matrix handle.

(cherry picked from commit f70d17722b4e620295674a73d4984956799e31e3)
---
 maintainers/maintainer-list.nix   | 1 -
 pkgs/by-name/bu/buck2/package.nix | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2eccda2627b7..0a37795104cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4605,7 +4605,6 @@
   cbarrete = {
     github = "cbarrete";
     githubId = 62146989;
-    matrix = "@cedric:cbarrete.com";
     name = "Cédric Barreteau";
   };
   cbleslie = {
diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
index 9cb994ba84f0..875f71567c6f 100644
--- a/pkgs/by-name/bu/buck2/package.nix
+++ b/pkgs/by-name/bu/buck2/package.nix
@@ -146,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
       thoughtpolice
       lf-
       _9999years
+      cbarrete
     ];
     platforms = [
       "x86_64-linux"
