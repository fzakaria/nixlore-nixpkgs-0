From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol: 6.0.1 -> 6.0.2
Date: Mon, 19 Oct 2026 05:02:38 +0000
Message-ID: <575844.patch.5edff281a938@nixpkgs.nixlore.dev>
In-Reply-To: <575844@nixpkgs.nixlore.dev>
References: <575844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575844/commits/5edff281a938be6107ae41b5428e0139e5373107
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index c4ab106a2767..c8bde874aace 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -6,7 +6,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exegol";
-  version = "6.0.1";
+  version = "6.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "ThePorgs";
     repo = "Exegol";
     tag = finalAttrs.version;
-    hash = "sha256-gfimS0Vmh8GFkW+ZvWMgdS7SbHbJb9K7ZI1aLNZLlj0=";
+    hash = "sha256-wOUvEA7W44ogYlVdCQHK8IVrlAVD1Ypq+UgryHXsuXs=";
   };
 
   build-system = with python3Packages; [ pdm-backend ];
