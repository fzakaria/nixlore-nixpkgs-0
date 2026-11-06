From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] Revert "python3Packages.evolutionhttp: 0.0.19 -> 0.1.0"
Date: Fri, 06 Nov 2026 01:25:06 +0000
Message-ID: <583840.patch.f46c0ddbe6d8@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/f46c0ddbe6d8a759b30400a69c784fda1c4bc4ff
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0e1166d5ee625ad2f2d05c31cdd6ed7d0296c0bb.
---
 pkgs/development/python-modules/evolutionhttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/evolutionhttp/default.nix b/pkgs/development/python-modules/evolutionhttp/default.nix
index d9b3a2a4a5f7..71114014c632 100644
--- a/pkgs/development/python-modules/evolutionhttp/default.nix
+++ b/pkgs/development/python-modules/evolutionhttp/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "evolutionhttp";
-  version = "0.1.0";
+  version = "0.0.19";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-idsvna8V3o2LDmcxMSrWr4AioiW0zjnKevpE0X922AA=";
+    hash = "sha256-VhWYhkrZVUDu1I6ZZTZlTUhNfpma29tEYBLoT7xBd1M=";
   };
 
   build-system = [ hatchling ];
