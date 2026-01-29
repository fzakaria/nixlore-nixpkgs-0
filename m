From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python314Packages.freebox-api: 1.2.2 -> 1.3.0
Date: Thu, 29 Jan 2026 21:41:46 +0000
Message-ID: <485148.patch.16db6778c8be@nixpkgs.nixlore.dev>
In-Reply-To: <485148@nixpkgs.nixlore.dev>
References: <485148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485148/commits/16db6778c8befce0e8c88400b3e6af968e6ef488
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/freebox-api/compare/v1.2.2...v1.3.0

Changelog: https://github.com/hacf-fr/freebox-api/releases/tag/v1.3.0
---
 pkgs/development/python-modules/freebox-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
index 6bd35c71d50e..94a21da03897 100644
--- a/pkgs/development/python-modules/freebox-api/default.nix
+++ b/pkgs/development/python-modules/freebox-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "freebox-api";
-  version = "1.2.2";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "freebox-api";
     tag = "v${version}";
-    hash = "sha256-piPC3F63Yqk1rYPYyIoEHSpC8TS4HyIVa8XbQlAgcqA=";
+    hash = "sha256-3rmOIHneGUtaLw+0Z0UTKoCSoJs70KKLjDPi0gOtV6I=";
   };
 
   build-system = [ poetry-core ];
