From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2026.11.0 -> 2026.11.2
Date: Wed, 02 Dec 2026 20:43:07 +0000
Message-ID: <596797.patch.a1ebc9ae7bc0@nixpkgs.nixlore.dev>
In-Reply-To: <596797@nixpkgs.nixlore.dev>
References: <596797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596797/commits/a1ebc9ae7bc0b17abdc2da638cb6b7b2a3803c85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/esphome/esphome/releases/tag/2026.11.1
Changelog: https://github.com/esphome/esphome/releases/tag/2026.11.2
Diff: https://github.com/esphome/esphome/compare/2026.11.0...2026.11.2
(cherry picked from commit 8634a0c200a2cff81eee00bd666b29b6f25d1c0a)
---
 pkgs/by-name/es/esphome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 20f39b421573..73f8ac1c7b6b 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -19,14 +19,14 @@ let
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
