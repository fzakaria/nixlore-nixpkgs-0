From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vector: 1.9.0 -> 1.9.1
Date: Mon, 07 Dec 2026 23:42:37 +0000
Message-ID: <599007.patch.b17cc37d3c4f@nixpkgs.nixlore.dev>
In-Reply-To: <599007@nixpkgs.nixlore.dev>
References: <599007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599007/commits/b17cc37d3c4f91f7b529d5ccb434255bad699fca
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/vector/compare/v1.9.0...v1.9.1

Changelog: https://github.com/scikit-hep/vector/releases/tag/v1.9.1
---
 pkgs/development/python-modules/vector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vector/default.nix b/pkgs/development/python-modules/vector/default.nix
index 99cecf6acb23..82a035748703 100644
--- a/pkgs/development/python-modules/vector/default.nix
+++ b/pkgs/development/python-modules/vector/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vector";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "vector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7LssN38bnxZDc1lUp0Tq+6oNjJcA5pTkR3UHAizKvoc=";
+    hash = "sha256-+9h7RoSUSL33MFyehPI1Lq6Ku7Tv9N0GKM8KozYCAA8=";
   };
 
   build-system = [
