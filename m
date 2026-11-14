From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2026.10.1 -> 2026.10.2
Date: Sat, 14 Nov 2026 02:51:05 +0000
Message-ID: <587940.patch.c0b86b7fab59@nixpkgs.nixlore.dev>
In-Reply-To: <587940@nixpkgs.nixlore.dev>
References: <587940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587940/commits/c0b86b7fab59a3ca9bbf51ef593ac031be2c8d35
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/esphome/esphome/compare/2026.10.1...2026.10.2

Changelog: https://github.com/esphome/esphome/releases/tag/2026.10.2
---
 pkgs/by-name/es/esphome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 5e8a32c04e2c..20aeaf843a53 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -24,14 +24,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "esphome";
-  version = "2026.10.1";
+  version = "2026.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "esphome";
     tag = finalAttrs.version;
-    hash = "sha256-JsPHa3aKHfSSdn31xGSn/+cKynQR8urmegDzCpZTjv0=";
+    hash = "sha256-DMz0dy8mYUglNP036EwVfPr6A0gIoA/YAk80+hhAwfM=";
   };
 
   patches = [
