From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.aioairzone: 1.0.5 -> 1.1.3
Date: Thu, 03 Dec 2026 01:24:24 +0000
Message-ID: <596878.patch.534d02816a95@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/534d02816a95ae51245ad120f5ab14c64b3fad73
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Noltari/aioairzone/compare/1.0.5...1.1.3

Changelog: https://github.com/Noltari/aioairzone/releases/tag/1.1.3
---
 pkgs/development/python-modules/aioairzone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone/default.nix b/pkgs/development/python-modules/aioairzone/default.nix
index 4e09dd5e750f..72ada4e959f2 100644
--- a/pkgs/development/python-modules/aioairzone/default.nix
+++ b/pkgs/development/python-modules/aioairzone/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioairzone";
-  version = "1.0.5";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone";
     tag = finalAttrs.version;
-    hash = "sha256-mYCArILj+B4eXdmK8hPAQP2/QYwDoZcYGGhy3p+VABQ=";
+    hash = "sha256-ISEUILVPfkE3V89gwoAGMjw0Bu92ymBstbG3jRLG+I4=";
   };
 
   build-system = [ setuptools ];
