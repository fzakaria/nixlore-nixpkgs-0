From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiotankerkoenig: 0.5.2 -> 0.5.3
Date: Thu, 14 May 2026 23:18:30 +0000
Message-ID: <520256.patch.ff43bb477535@nixpkgs.nixlore.dev>
In-Reply-To: <520256@nixpkgs.nixlore.dev>
References: <520256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520256/commits/ff43bb4775356d5fc1cd50330aa0d0994344006f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jpbede/aiotankerkoenig/compare/v0.5.2...v0.5.3

Changelog: https://github.com/jpbede/aiotankerkoenig/releases/tag/v0.5.3
---
 pkgs/development/python-modules/aiotankerkoenig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotankerkoenig/default.nix b/pkgs/development/python-modules/aiotankerkoenig/default.nix
index 979dfe936e41..63186466abeb 100644
--- a/pkgs/development/python-modules/aiotankerkoenig/default.nix
+++ b/pkgs/development/python-modules/aiotankerkoenig/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiotankerkoenig";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpbede";
     repo = "aiotankerkoenig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LpaJyx5w0htbvWJ8kL8BlyMdlLOKlR6p+XW7qWMhXZo=";
+    hash = "sha256-0s0wapqMb0R/0aa7jlJLHgs7cXhLrqUjMiwZj2kUGEw=";
   };
 
   postPatch = ''
