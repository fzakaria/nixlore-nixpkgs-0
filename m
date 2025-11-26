From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elkm1-lib: 2.2.12 -> 2.2.13
Date: Wed, 26 Nov 2025 20:39:58 +0000
Message-ID: <465367.patch.6efd48621d26@nixpkgs.nixlore.dev>
In-Reply-To: <465367@nixpkgs.nixlore.dev>
References: <465367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465367/commits/6efd48621d2664711bfdfee8c19086a80c295bb4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gwww/elkm1/compare/2.2.12...2.2.13

Changelog: https://github.com/gwww/elkm1/blob/2.2.13/CHANGELOG.md
---
 pkgs/development/python-modules/elkm1-lib/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index ee20c43cdff3..5652526d88cf 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -1,33 +1,28 @@
 {
   lib,
-  async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
   pyserial-asyncio-fast,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "elkm1-lib";
-  version = "2.2.12";
+  version = "2.2.13";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "gwww";
     repo = "elkm1";
     tag = version;
-    hash = "sha256-66Yen8QZAIKzMePFzxOgeprTIMKj3fanicMCBeqhyO4=";
+    hash = "sha256-Z8OfaRggVkGzX7d/O8a7L110ophj3sKD2x5JskusUe8=";
   };
 
   build-system = [ hatchling ];
 
   dependencies = [
-    async-timeout
     pyserial-asyncio-fast
   ];
 
