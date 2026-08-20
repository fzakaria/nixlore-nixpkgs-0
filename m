From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.hatchling: 1.31.0 -> 1.32.0
Date: Thu, 20 Aug 2026 11:42:44 +0000
Message-ID: <554671.patch.bd2dc3288b24@nixpkgs.nixlore.dev>
In-Reply-To: <554671@nixpkgs.nixlore.dev>
References: <554671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554671/commits/bd2dc3288b24cceeb8277ef5f0c83859ee5f3732
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/hatch/releases/tag/hatchling-v1.32.0

This includes adding tomlkit as a dependency.
---
 pkgs/development/python-modules/hatchling/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index eff0884950cf..217361b822d3 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -8,6 +8,7 @@
   packaging,
   pathspec,
   pluggy,
+  tomlkit,
   trove-classifiers,
 
   # tests
@@ -19,12 +20,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatchling";
-  version = "1.31.0";
+  version = "1.32.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-a0itQGikgu1yObOoIVvFW0eq0zRdWN/JTlU8XS1GIRs=";
+    hash = "sha256-C9veSlKwbDfj7KOV+Fp2K/DvBv43T9iuQp3GvhAjD18=";
   };
 
   # listed in backend/pyproject.toml
@@ -33,6 +34,7 @@ buildPythonPackage (finalAttrs: {
     packaging
     pathspec
     pluggy
+    tomlkit
     trove-classifiers
   ];
 
