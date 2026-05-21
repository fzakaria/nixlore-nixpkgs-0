From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zeroconf: 0.148.0 -> 0.149.15
Date: Thu, 21 May 2026 13:54:47 +0000
Message-ID: <522667.patch.95960392efcc@nixpkgs.nixlore.dev>
In-Reply-To: <522667@nixpkgs.nixlore.dev>
References: <522667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522667/commits/95960392efccfd2c16799558f70278c55f25c7b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/0.148.0...0.149.15

Changelog: https://github.com/python-zeroconf/python-zeroconf/blob/0.149.15/CHANGELOG.md
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 918408066c91..de1065716e79 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.148.0";
+  version = "0.149.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jstasiak";
     repo = "python-zeroconf";
     tag = version;
-    hash = "sha256-odjuJrUXQXn3WeF/oS8DLO937p2nHpSk9QGO4Tgsd8o=";
+    hash = "sha256-FhGe4TE0fl7b2VhGoqK2/3DEpOAwfZaAjPuHzeFaH8M=";
   };
 
   build-system = [
