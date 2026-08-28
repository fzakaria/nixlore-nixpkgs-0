From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.openccu-loom-types: 0.3.10 -> 0.5.5
Date: Fri, 28 Aug 2026 05:20:11 +0000
Message-ID: <557252.patch.6e7ed62a53bd@nixpkgs.nixlore.dev>
In-Reply-To: <557252@nixpkgs.nixlore.dev>
References: <557252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557252/commits/6e7ed62a53bd661c987f7918c36427e908f406b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-types/compare/v0.3.10...v0.5.5

Changelog: https://github.com/SukramJ/openccu-loom-types/blob/v0.5.5/changelog.md
---
 .../development/python-modules/openccu-loom-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-types/default.nix b/pkgs/development/python-modules/openccu-loom-types/default.nix
index 5e97fda1c71f..87d2c5f4e39d 100644
--- a/pkgs/development/python-modules/openccu-loom-types/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-types/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-types";
-  version = "0.3.10";
+  version = "0.5.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-types";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dEqDQW+WllrhE2bBzVflQSy39SeRGhBhNTBvi4OVxSw=";
+    hash = "sha256-zA/yLUwnmu4hmdWK1OuZ77mTnaM1p8ZEqSl41dN2a+w=";
   };
 
   build-system = [ setuptools ];
