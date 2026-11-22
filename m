From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiowebostv: 1.1.0 -> 1.1.1
Date: Sun, 22 Nov 2026 11:21:01 +0000
Message-ID: <591704.patch.69283a8018cc@nixpkgs.nixlore.dev>
In-Reply-To: <591704@nixpkgs.nixlore.dev>
References: <591704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591704/commits/69283a8018ccc8055c58cdc0246b57cfb22398f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiowebostv/compare/v1.1.0...v1.1.1

Changelog: https://github.com/home-assistant-libs/aiowebostv/releases/tag/v1.1.1
---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 31b03485fbc7..96d897ba7608 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-FKLBpvKq39GAh0+bZgF5bj/KaqAsETxoLv5NfP69Twk=";
+    hash = "sha256-BE1WYTpYkryMvwfvu9Ej63/zSTwKnHxfU2SqgcTN16c=";
   };
 
   postPatch = ''
