From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.aiowebostv: 0.9.0 -> 0.9.1
Date: Fri, 07 Aug 2026 20:59:28 +0000
Message-ID: <550308.patch.72a4d5338d8c@nixpkgs.nixlore.dev>
In-Reply-To: <550308@nixpkgs.nixlore.dev>
References: <550308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550308/commits/72a4d5338d8cebee91a7324d027bb087ba7acbe5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiowebostv/compare/v0.9.0...v0.9.1

Changelog: https://github.com/home-assistant-libs/aiowebostv/releases/tag/v0.9.1
---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index b9a9ea973de8..65f3587eeca5 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-fdP5IfgjSFufHqbjujg68udF1mZTd1cHc5H0TogclUU=";
+    hash = "sha256-rHbGKJrEl/Rot7sW8KFK/a2bOF+XWfYbLlUs/1bqf2U=";
   };
 
   postPatch = ''
