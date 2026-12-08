From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] python3Packages.aioshelly: 14.7.0 -> 14.8.0
Date: Tue, 08 Dec 2026 00:27:00 +0000
Message-ID: <599026.patch.973c25b4d9e7@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/973c25b4d9e799ac97f825d07528590b70e5d25c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioshelly/compare/14.7.0...14.8.0

Changelog: https://github.com/home-assistant-libs/aioshelly/releases/tag/14.8.0
---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index c4ad3c54c05a..7991b778c553 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioshelly";
-  version = "14.7.0";
+  version = "14.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     tag = finalAttrs.version;
-    hash = "sha256-om2Cp8jUYdWqhotpnQ+1kWdlD1oCTnKCbY0B3LjQdnY=";
+    hash = "sha256-r65d448zbl5gS+37AEoTCABsnHGHTgAOt0zHecsRHMc=";
   };
 
   build-system = [ setuptools ];
