From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simplepush: 3.8.1 -> 3.9.0
Date: Thu, 05 Nov 2026 00:42:54 +0000
Message-ID: <583402.patch.b38571e7a462@nixpkgs.nixlore.dev>
In-Reply-To: <583402@nixpkgs.nixlore.dev>
References: <583402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583402/commits/b38571e7a46255fb855ee84f592a1fb9bb7fc6a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/simplepush/simplepush-python/compare/v3.8.1...v3.9.0
---
 pkgs/development/python-modules/simplepush/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplepush/default.nix b/pkgs/development/python-modules/simplepush/default.nix
index b96e20c68548..63b3f0bd730d 100644
--- a/pkgs/development/python-modules/simplepush/default.nix
+++ b/pkgs/development/python-modules/simplepush/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "simplepush";
-  version = "3.8.1";
+  version = "3.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simplepush";
     repo = "simplepush-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J/kP0D70Ry+Wq081SH/Mn9RLTjBDQ0h/UBFa8k0PMIU=";
+    hash = "sha256-xRYFvbrfhsd0qOLAH79sXKBVDdWxTq+cNGQni4783HA=";
   };
 
   build-system = [ hatchling ];
