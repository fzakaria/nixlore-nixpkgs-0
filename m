From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.volkswagencarnet: 5.1.6 -> 5.1.8
Date: Mon, 01 Dec 2025 20:18:12 +0000
Message-ID: <466936.patch.8f621a24fc37@nixpkgs.nixlore.dev>
In-Reply-To: <466936@nixpkgs.nixlore.dev>
References: <466936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466936/commits/8f621a24fc375358e509d09414f7fd5aeb0f0930
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robinostlund/volkswagencarnet/compare/v5.1.6...v5.1.8

Changelog: https://github.com/robinostlund/volkswagencarnet/releases/tag/v5.1.8
---
 pkgs/development/python-modules/volkswagencarnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volkswagencarnet/default.nix b/pkgs/development/python-modules/volkswagencarnet/default.nix
index e9c4725b62a2..fa6b44ec23ac 100644
--- a/pkgs/development/python-modules/volkswagencarnet/default.nix
+++ b/pkgs/development/python-modules/volkswagencarnet/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "volkswagencarnet";
-  version = "5.1.6";
+  version = "5.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "volkswagencarnet";
     tag = "v${version}";
-    hash = "sha256-GLsL9bvgLlfqiQdaIszthXXG/o4lKB4vAz5TMFfoGs8=";
+    hash = "sha256-LH8w+sIInez5hUM/rj1C8ew/RlfKTPKh0ZgLt6cRcnY=";
   };
 
   postPatch = ''
