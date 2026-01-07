From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyjvcprojector: 1.1.2 -> 1.1.3
Date: Wed, 07 Jan 2026 11:14:22 +0000
Message-ID: <477705.patch.d80bb4778812@nixpkgs.nixlore.dev>
In-Reply-To: <477705@nixpkgs.nixlore.dev>
References: <477705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477705/commits/d80bb47788128c2cd5304215887156a78e2b47cd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SteveEasley/pyjvcprojector/compare/v1.1.2...v1.1.3

Changelog: https://github.com/SteveEasley/pyjvcprojector/releases/tag/v1.1.3
---
 pkgs/development/python-modules/pyjvcprojector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjvcprojector/default.nix b/pkgs/development/python-modules/pyjvcprojector/default.nix
index 470b56b669cb..a511231f6fec 100644
--- a/pkgs/development/python-modules/pyjvcprojector/default.nix
+++ b/pkgs/development/python-modules/pyjvcprojector/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyjvcprojector";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SteveEasley";
     repo = "pyjvcprojector";
     tag = "v${version}";
-    hash = "sha256-ow9pCigbQpxLibIq1hsRifXuzJfbWnqpWmnkM5lC3I4=";
+    hash = "sha256-j8/PHGElJf45SptvIWDt1M1PEkbtHCW3XDQezUHdOM4=";
   };
 
   build-system = [ setuptools ];
