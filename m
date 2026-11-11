From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-parsers: 3.0.0 -> 3.2.0
Date: Wed, 11 Nov 2026 09:42:37 +0000
Message-ID: <586641.patch.0a21c4a0f7b1@nixpkgs.nixlore.dev>
In-Reply-To: <586641@nixpkgs.nixlore.dev>
References: <586641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586641/commits/0a21c4a0f7b113f824074bd3dced22db7ca45ca0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvideolibs/onvif-parsers/compare/v3.0.0...v3.2.0

Changelog: https://github.com/openvideolibs/onvif-parsers/blob/v3.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/onvif-parsers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index 832014541c07..bb3d65bd8b67 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-parsers";
-  version = "3.0.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "onvif-parsers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tQ3w0jUueyw6rjxJb+qjeXGAlAGuDXOocuoA67DZRYQ=";
+    hash = "sha256-LAoxrr5E5QLqoa1UB0rCkic93xORGC9vnxfHS7Cr6+s=";
   };
 
   build-system = [ setuptools ];
