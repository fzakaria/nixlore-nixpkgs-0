From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyotgw: 2.2.3 -> 2.3.0
Date: Thu, 03 Dec 2026 08:37:28 +0000
Message-ID: <596984.patch.51557ff4a899@nixpkgs.nixlore.dev>
In-Reply-To: <596984@nixpkgs.nixlore.dev>
References: <596984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596984/commits/51557ff4a8993e622417ebf3a9195ab344cd61a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mvn23/pyotgw/compare/2.2.3...2.3.0

Changelog: https://github.com/mvn23/pyotgw/blob/2.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/pyotgw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
index 876644f8719b..8cf889c74394 100644
--- a/pkgs/development/python-modules/pyotgw/default.nix
+++ b/pkgs/development/python-modules/pyotgw/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyotgw";
-  version = "2.2.3";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mvn23";
     repo = "pyotgw";
     tag = finalAttrs.version;
-    hash = "sha256-0F+UBIPk+A9z0YJtLVlJAqzMre8GZAio720SCi2dorE=";
+    hash = "sha256-+e9c8EuBMOoYrepFoUZ/vv9M/H++v8shSqp6Yma3SiY=";
   };
 
   build-system = [ setuptools ];
