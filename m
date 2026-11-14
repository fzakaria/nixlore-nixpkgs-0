From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.5.6 -> 4.5.7
Date: Sat, 14 Nov 2026 14:09:35 +0000
Message-ID: <588187.patch.131c976fb9b5@nixpkgs.nixlore.dev>
In-Reply-To: <588187@nixpkgs.nixlore.dev>
References: <588187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588187/commits/131c976fb9b54be9b6a84c38f4f884c58e3e2523
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dd734276b655088b9d220f22ff9aba92f6cd1a8f)
---
 pkgs/by-name/gl/glances/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
index 9b45d7c33ba7..dcb185080f13 100644
--- a/pkgs/by-name/gl/glances/package.nix
+++ b/pkgs/by-name/gl/glances/package.nix
@@ -11,7 +11,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "glances";
-  version = "4.5.6";
+  version = "4.5.7";
   pyproject = true;
 
   disabled = python3Packages.isPyPy;
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ygXPInfs3jw0Uw3G8DK9llyCpzrtK2/szmKersxCTSI=";
+    hash = "sha256-4SaIrvudjK2NGe13PscO3+5EYr2zgzb1mhRvTlEAZyg=";
   };
 
   build-system = with python3Packages; [ setuptools ];
