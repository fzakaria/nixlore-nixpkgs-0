From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.google-crc32c: 1.7.1 -> 1.8.0
Date: Wed, 31 Dec 2025 09:40:55 +0000
Message-ID: <475527.patch.d0180d6ada90@nixpkgs.nixlore.dev>
In-Reply-To: <475527@nixpkgs.nixlore.dev>
References: <475527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475527/commits/d0180d6ada9087308ecf86ba4f713b0a3b48da6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/googleapis/python-crc32c/compare/v1.7.1...v1.8.0

Changelog: https://github.com/googleapis/python-crc32c/blob/v1.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/google-crc32c/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-crc32c/default.nix b/pkgs/development/python-modules/google-crc32c/default.nix
index 282cb7d325c6..3162aebcf805 100644
--- a/pkgs/development/python-modules/google-crc32c/default.nix
+++ b/pkgs/development/python-modules/google-crc32c/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "google-crc32c";
-  version = "1.7.1";
+  version = "1.8.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "googleapis";
     repo = "python-crc32c";
     tag = "v${version}";
-    hash = "sha256-YXXoEXnJckF1kqpLXbIbJEcW+le6aeKyc6Y6xmf0SSw=";
+    hash = "sha256-bNTWyOWie1tPiptJ6NPCyC5kzcCpgOZ0w5hKVw07iwc=";
   };
 
   build-system = [ setuptools ];
