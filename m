From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.resvg-py: 0.3.4 -> 0.4.0
Date: Thu, 06 Aug 2026 00:55:25 +0000
Message-ID: <549709.patch.d948382ff3ee@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709/commits/d948382ff3ee99ca4279437840836a923011c374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/baseplate-admin/resvg-py/releases/tag/0.4.0
---
 pkgs/development/python-modules/resvg-py/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/resvg-py/default.nix b/pkgs/development/python-modules/resvg-py/default.nix
index 3670f085f13e..a36d03351c57 100644
--- a/pkgs/development/python-modules/resvg-py/default.nix
+++ b/pkgs/development/python-modules/resvg-py/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resvg-py";
-  version = "0.3.4";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "baseplate-admin";
     repo = "resvg-py";
     tag = finalAttrs.version;
-    hash = "sha256-SRY22I4wK3v8RrwkS3/5YjBe+IRLnUS/KYYThDUByXY=";
+    hash = "sha256-rVxZQG4h1QukNK52LFcmC2UMfiKjbj90hxGv/8Je5tA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-5gyzo48SEct7kaN9ckectoHsuS1EJcJOdT+dxpKw+QQ=";
+    hash = "sha256-+vklL6/8pQ4EWdCA2if9oEzAt+xgoP5c8KgeYUfuSq0=";
   };
 
   build-system = [
