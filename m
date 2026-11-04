From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bitvis-protobuf: 2.0.4 -> 2.0.5
Date: Wed, 04 Nov 2026 22:42:15 +0000
Message-ID: <583358.patch.3516558d2ca5@nixpkgs.nixlore.dev>
In-Reply-To: <583358@nixpkgs.nixlore.dev>
References: <583358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583358/commits/3516558d2ca5b524f848d18093b34236e524c328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitvis-io/bitvis-protobuf/compare/2.0.4...2.0.5

Changelog: https://github.com/bitvis-io/bitvis-protobuf/releases/tag/2.0.5
---
 pkgs/development/python-modules/bitvis-protobuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitvis-protobuf/default.nix b/pkgs/development/python-modules/bitvis-protobuf/default.nix
index e1ee6b55e9d3..79e8674a7632 100644
--- a/pkgs/development/python-modules/bitvis-protobuf/default.nix
+++ b/pkgs/development/python-modules/bitvis-protobuf/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bitvis-protobuf";
-  version = "2.0.4";
+  version = "2.0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bitvis-io";
     repo = "bitvis-protobuf";
     tag = finalAttrs.version;
-    hash = "sha256-WLbWm37VsyTJ2wba8K5dGnILsmp31Kd7OFgK0ScwhRA=";
+    hash = "sha256-kwlohD4QsWYUE3mX3V3kneGRv3vA3HaS2dCGfOftmEI=";
   };
 
   postPatch = ''
