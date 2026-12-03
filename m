From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fromager: 0.104.0 -> 0.105.0
Date: Thu, 03 Dec 2026 00:48:22 +0000
Message-ID: <596867.patch.9365a1549665@nixpkgs.nixlore.dev>
In-Reply-To: <596867@nixpkgs.nixlore.dev>
References: <596867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596867/commits/9365a15496654ea4f8d0a299fac22d25cf1fb9e1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d5136b7cd61aac6655cd2f5babfa24435d320710)
---
 pkgs/by-name/fr/fromager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 34a2e4defa43..941c3ba9648a 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.104.0";
+  version = "0.105.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-2KfWEM+ij2f6Nx6cEIPzgDDxvjIPu0b+7RH8YDOLlX0=";
+    hash = "sha256-RTu0wjfO5o1ByjNMK5YllqW9eg/dI62H6GRSEBbZ9tg=";
   };
 
   build-system = with python3Packages; [
