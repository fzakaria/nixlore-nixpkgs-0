From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.earth2studio: 0.18.0 -> 0.19.0
Date: Thu, 01 Oct 2026 12:32:58 +0000
Message-ID: <569014.patch.8f458fa334f3@nixpkgs.nixlore.dev>
In-Reply-To: <569014@nixpkgs.nixlore.dev>
References: <569014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569014/commits/8f458fa334f3e0111c0a4213dd93c9a56b063257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/earth2studio/compare/0.18.0...0.19.0

Changelog: https://github.com/NVIDIA/earth2studio/blob/0.19.0/CHANGELOG.md
---
 pkgs/development/python-modules/earth2studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/earth2studio/default.nix b/pkgs/development/python-modules/earth2studio/default.nix
index c60187f9f119..4fdb4bf14d2d 100644
--- a/pkgs/development/python-modules/earth2studio/default.nix
+++ b/pkgs/development/python-modules/earth2studio/default.nix
@@ -45,7 +45,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "earth2studio";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     owner = "NVIDIA";
     repo = "earth2studio";
     tag = finalAttrs.version;
-    hash = "sha256-7YXuqlfKB91uwPP/1GOThpnHS/VjPYYb/kCuFqebOVk=";
+    hash = "sha256-10Q0d86pmQGlDSXFpYpson4k38HWSPz913BggkhRfa0=";
   };
 
   postPatch =
