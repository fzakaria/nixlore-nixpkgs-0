From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonargparse: 4.47.0 -> 4.48.0
Date: Mon, 27 Apr 2026 12:19:47 +0000
Message-ID: <513992.patch.0b2b55d94475@nixpkgs.nixlore.dev>
In-Reply-To: <513992@nixpkgs.nixlore.dev>
References: <513992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513992/commits/0b2b55d94475cf7fd9861581c080ffdbd4392bb0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/omni-us/jsonargparse/compare/v4.47.0...v4.48.0

Changelog: https://github.com/omni-us/jsonargparse/blob/v4.48.0/CHANGELOG.rst
---
 pkgs/development/python-modules/jsonargparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index c656d24a6554..fb6f60699f4d 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jsonargparse";
-  version = "4.47.0";
+  version = "4.48.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omni-us";
     repo = "jsonargparse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iZiXIeoxohbiKgE7oMy6q9kc3m0AxPFgoQunXmZDjYA=";
+    hash = "sha256-bHvtZjNOfTt7B8FX8taIgyHhNWy/BAiBA8rpG5OjTVM=";
   };
 
   build-system = [ setuptools ];
