From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onvif-zeep-async: 4.2.1 -> 4.3.0
Date: Wed, 07 Oct 2026 05:49:00 +0000
Message-ID: <571189.patch.8cd67a8e42f6@nixpkgs.nixlore.dev>
In-Reply-To: <571189@nixpkgs.nixlore.dev>
References: <571189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571189/commits/8cd67a8e42f6e2001c1bf2d3cd8d0ee9fc82313f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvideolibs/python-onvif-zeep-async/compare/v4.2.1...v4.3.0

Changelog: https://github.com/openvideolibs/python-onvif-zeep-async/releases/tag/v4.3.0
---
 pkgs/development/python-modules/onvif-zeep-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-zeep-async/default.nix b/pkgs/development/python-modules/onvif-zeep-async/default.nix
index b2c8ae47f452..35545fe6dd36 100644
--- a/pkgs/development/python-modules/onvif-zeep-async/default.nix
+++ b/pkgs/development/python-modules/onvif-zeep-async/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-zeep-async";
-  version = "4.2.1";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "python-onvif-zeep-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7o9rzpXLNX5Ibaj74bNbFZ6v55SMDyzYjutvimOxbYk=";
+    hash = "sha256-2/lkBwXFKmSGrETNqJqN6PBqtJxdFBivqbee3h9BwTM=";
   };
 
   postPatch = ''
