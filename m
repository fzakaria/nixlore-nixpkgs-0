From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.publicsuffixlist: 1.1.2.20261201 -> 1.1.2.20261203
Date: Thu, 03 Dec 2026 07:50:08 +0000
Message-ID: <596943.patch.7b2232891726@nixpkgs.nixlore.dev>
In-Reply-To: <596943@nixpkgs.nixlore.dev>
References: <596943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596943/commits/7b22328917266fa5f15f10272f5f11410fda97e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ko-zu/psl/blob/v1.1.2.20261203-gha/CHANGES.md
---
 pkgs/development/python-modules/publicsuffixlist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/publicsuffixlist/default.nix b/pkgs/development/python-modules/publicsuffixlist/default.nix
index 9c26e4a67344..05b2d857d139 100644
--- a/pkgs/development/python-modules/publicsuffixlist/default.nix
+++ b/pkgs/development/python-modules/publicsuffixlist/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "publicsuffixlist";
-  version = "1.1.2.20261201";
+  version = "1.1.2.20261203";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-elRrysc3hSrYZK7uL7MUL2CPmzkdQ0yeVjwWuCdQVOs=";
+    hash = "sha256-NjwmLpdB3pj3cAmDb/FFfhMQEyJPTjLqyLXs2dBW3gY=";
   };
 
   postPatch = ''
