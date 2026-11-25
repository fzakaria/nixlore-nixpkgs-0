From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkslides: 2.0.23 -> 2.0.24
Date: Wed, 25 Nov 2026 21:36:59 +0000
Message-ID: <593306.patch.e27b2a9de85e@nixpkgs.nixlore.dev>
In-Reply-To: <593306@nixpkgs.nixlore.dev>
References: <593306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593306/commits/e27b2a9de85e861b04dbcdc867b07bf647ca0af7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkslides/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix
index 9d5898039cfe..2cfaae0d41ad 100644
--- a/pkgs/by-name/mk/mkslides/package.nix
+++ b/pkgs/by-name/mk/mkslides/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mkslides";
-  version = "2.0.23";
+  version = "2.0.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MartenBE";
     repo = "mkslides";
     tag = finalAttrs.version;
-    hash = "sha256-pmlMZzOhTdgPf/D6NLLg3j/RZP4ldW3sOgafwZJtdtc=";
+    hash = "sha256-yw5punoEG6oSl91vDQQPDddFNyFSK8K7Jgdzs/FZtgQ=";
     fetchSubmodules = true; # reveal.js and highlight.js are submodules.
   };
 
