From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.aioshelly: 14.0.1 -> 14.7.0
Date: Thu, 03 Dec 2026 01:24:38 +0000
Message-ID: <596878.patch.ea902b58872b@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ea902b58872ba727f1b7f6c29a3c0ac01012aff1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioshelly/compare/14.0.1...14.7.0

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/14.7.0
---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index 9b49ec710304..c4ad3c54c05a 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "14.0.1";
+  version = "14.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-ZJrHyyYyUycr3R2CgUc/I7GmnnkzIuJBy4x0I/OUP6A=";
+    hash = "sha256-om2Cp8jUYdWqhotpnQ+1kWdlD1oCTnKCbY0B3LjQdnY=";
   };
 
   build-system = [ setuptools ];
