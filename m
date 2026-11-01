From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scanpy: 1.12.4 -> 1.12.5
Date: Sun, 01 Nov 2026 17:56:41 +0000
Message-ID: <581858.patch.746380fe7cf7@nixpkgs.nixlore.dev>
In-Reply-To: <581858@nixpkgs.nixlore.dev>
References: <581858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581858/commits/746380fe7cf700e5085bd00f71bcfbea95acdd93
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scverse/scanpy/compare/1.12.4...1.12.5

Changelog: https://github.com/scverse/scanpy/releases/tag/1.12.5
---
 pkgs/development/python-modules/scanpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
index d8910d1486b4..5154f52cb554 100644
--- a/pkgs/development/python-modules/scanpy/default.nix
+++ b/pkgs/development/python-modules/scanpy/default.nix
@@ -64,7 +64,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scanpy";
-  version = "1.12.4";
+  version = "1.12.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -72,7 +72,7 @@ buildPythonPackage (finalAttrs: {
     owner = "scverse";
     repo = "scanpy";
     tag = finalAttrs.version;
-    hash = "sha256-TToqDM4Ze5zdt9hQ/0G2SXsTmtZmzyZ7+etn1dqfH/U=";
+    hash = "sha256-uHXgLJv8ViBhShxfo7jAAm9mMuC3jtyj37JtE55zkxY=";
   };
 
   # Otherwise, several tests fail to be collected:
