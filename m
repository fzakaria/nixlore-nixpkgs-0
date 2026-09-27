From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: 5.1.13 -> 6.0.1
Date: Sun, 27 Sep 2026 23:37:37 +0000
Message-ID: <567699.patch.87120976b8bc@nixpkgs.nixlore.dev>
In-Reply-To: <567699@nixpkgs.nixlore.dev>
References: <567699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567699/commits/87120976b8bc3106b7281534d4a8962005ff370c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 17957ffdf24a..659e8d0bc3a5 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,7 +6,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exegol";
-  version = "5.1.13";
+  version = "6.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ThePorgs";
     repo = "Exegol";
     tag = finalAttrs.version;
-    hash = "sha256-0nBXXWsFwfaVdHvwa+pjl8s/KLi4GPpNuHClTGdFVKY=";
+    hash = "sha256-gfimS0Vmh8GFkW+ZvWMgdS7SbHbJb9K7ZI1aLNZLlj0=";
   };
 
   build-system = with python3Packages; [ pdm-backend ];
