From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssh-audit: 3.3.0 -> 3.9.0
Date: Mon, 06 Jul 2026 15:59:54 +0000
Message-ID: <538997.patch.a09bc28f2e06@nixpkgs.nixlore.dev>
In-Reply-To: <538997@nixpkgs.nixlore.dev>
References: <538997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538997/commits/a09bc28f2e06084577cc0b4d40bd75278f23dce8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jtesta/ssh-audit/compare/v3.3.0...v3.9.0

Changelog: https://github.com/jtesta/ssh-audit/releases/tag/v3.9.0
---
 pkgs/by-name/ss/ssh-audit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssh-audit/package.nix b/pkgs/by-name/ss/ssh-audit/package.nix
index 02e37ef1349c..b644f60e6bf4 100644
--- a/pkgs/by-name/ss/ssh-audit/package.nix
+++ b/pkgs/by-name/ss/ssh-audit/package.nix
@@ -8,7 +8,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ssh-audit";
-  version = "3.3.0";
+  version = "3.9.0";
   pyproject = true;
 
   outputs = [
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "jtesta";
     repo = "ssh-audit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sjYKQpn37zH3xpuIiZAjCn0DyLqqoQDwuz7PKDfkeTM=";
+    hash = "sha256-JWhKtQk9jLumblM3eKchPtlqeGgM+/NW7jZ7+dq6w3Y=";
   };
 
   build-system = with python3Packages; [ setuptools ];
