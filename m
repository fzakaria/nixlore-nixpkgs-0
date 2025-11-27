From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/43] python3Packages.hass-nabucasa: 1.6.1 -> 1.7.0
Date: Thu, 27 Nov 2025 00:21:33 +0000
Message-ID: <465435.patch.75954c1e8c44@nixpkgs.nixlore.dev>
In-Reply-To: <465435@nixpkgs.nixlore.dev>
References: <465435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465435/commits/75954c1e8c440bbcb0abca2b12c76556e723169f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/1.6.1...1.7.0

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/1.6.2
           https://github.com/NabuCasa/hass-nabucasa/releases/tag/1.7.0
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 66c13729c251..3af023c0f9ee 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -10,6 +10,7 @@
   cryptography,
   fetchFromGitHub,
   freezegun,
+  grpcio,
   josepy,
   litellm,
   pycognito,
@@ -31,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "hass-nabucasa";
-  version = "1.6.1";
+  version = "1.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -40,7 +41,7 @@ buildPythonPackage rec {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = version;
-    hash = "sha256-LBJPzMosSgfdONu2preIBKmlKhY4P+jFTmR8u2BKCZI=";
+    hash = "sha256-22DCn6ITrpH4bevAvfogA1f4llwuk5vIn3rKieedVfg=";
   };
 
   postPatch = ''
@@ -63,6 +64,7 @@ buildPythonPackage rec {
     attrs
     ciso8601
     cryptography
+    grpcio
     josepy
     litellm
     pycognito
