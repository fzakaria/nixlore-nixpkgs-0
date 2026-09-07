From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.redisvl: 0.26.0 -> 0.27.1
Date: Mon, 07 Sep 2026 18:48:07 +0000
Message-ID: <560986.patch.a18f5739dd3d@nixpkgs.nixlore.dev>
In-Reply-To: <560986@nixpkgs.nixlore.dev>
References: <560986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560986/commits/a18f5739dd3de509ca6fb0f18318ae46e0895f32
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis-vl-python/releases/tag/v0.27.1

diff: https://github.com/redis/redis-vl-python/compare/v0.26.0...v0.27.1
---
 pkgs/development/python-modules/redisvl/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/redisvl/default.nix b/pkgs/development/python-modules/redisvl/default.nix
index b91bf868305c..7fd96ae498d6 100644
--- a/pkgs/development/python-modules/redisvl/default.nix
+++ b/pkgs/development/python-modules/redisvl/default.nix
@@ -15,20 +15,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "redisvl";
-  version = "0.26.0";
+  version = "0.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis-vl-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-za3ZFvB8/BiQrzjEC2iF33tpAI/l5ghZzoVpN5ISUco=";
+    hash = "sha256-0jrSr3fhYt/ofqNBzFl6DM6fY8BaN7fsrCwwVGmlO0A=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "redis" ];
-
   dependencies = [
     numpy
     pyyaml
