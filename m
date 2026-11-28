From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.youless-api: 2.2.0 -> 2.2.1
Date: Sat, 28 Nov 2026 09:50:37 +0000
Message-ID: <594523.patch.c9bb92b8142f@nixpkgs.nixlore.dev>
In-Reply-To: <594523@nixpkgs.nixlore.dev>
References: <594523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594523/commits/c9bb92b8142ffc01cf91e6bedaa4b7c3ab284cca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gjong/youless-python-bridge/compare/2.2.0...2.2.1

Changelog: https://github.com/gjong/youless-python-bridge/releases/tag/2.2.1
---
 pkgs/development/python-modules/youless-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/youless-api/default.nix b/pkgs/development/python-modules/youless-api/default.nix
index 092531add06a..e64c3be228c2 100644
--- a/pkgs/development/python-modules/youless-api/default.nix
+++ b/pkgs/development/python-modules/youless-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "youless-api";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gjong";
     repo = "youless-python-bridge";
     tag = version;
-    hash = "sha256-BAIwShbIZaX5QOkxajwv6vtL8/EouHA3ELCLAm9ylKA=";
+    hash = "sha256-uYKPn8P8AUtnFdgYEbxrQEgbviNRD8+2PBrO6ehMM1g=";
   };
 
   env.PUBLISH_VERSION = version;
