From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2026.11.0 -> 2026.11.2
Date: Wed, 02 Dec 2026 13:51:00 +0000
Message-ID: <596610.patch.8634a0c200a2@nixpkgs.nixlore.dev>
In-Reply-To: <596610@nixpkgs.nixlore.dev>
References: <596610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596610/commits/8634a0c200a2cff81eee00bd666b29b6f25d1c0a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/esphome/esphome/releases/tag/2026.11.1
Changelog: https://github.com/esphome/esphome/releases/tag/2026.11.2
Diff: https://github.com/esphome/esphome/compare/2026.11.0...2026.11.2
---
 pkgs/by-name/es/esphome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 36f6f50a0645..2f59d24c46a1 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -20,14 +20,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.11.0";
+  version = "2026.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-JY7USkJL/+3yd+EE9atCgldrEFox8EZfDTrpKQ3X19w=";
+    hash = "sha256-X9kaWl3hKOlIR2yYj477AwHVtacaaWJUTqczTSkV320=";
   };
 
   patches = [
