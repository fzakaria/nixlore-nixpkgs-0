From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python3Packages.ale-py: 0.12.0 -> 0.12.1
Date: Wed, 02 Sep 2026 23:15:24 +0000
Message-ID: <559318.patch.8e929b2a535e@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/8e929b2a535ed6f9097235c1d5b2cf0d2929e3dc
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Arcade-Learning-Environment/compare/v0.12.0...v0.12.1

Changelog: https://github.com/Farama-Foundation/Arcade-Learning-Environment/releases/tag/v0.12.1
---
 pkgs/development/python-modules/ale-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index 3185b3d0057f..0711d50e8663 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ale-py";
-  version = "0.12.0";
+  version = "0.12.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Farama-Foundation";
     repo = "Arcade-Learning-Environment";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hFbreHk0i4h+JOyvDYcNX3TmwgvxNC5U0l5Xrqqz1zQ=";
+    hash = "sha256-1oIF45+GZFWuRzXR5Hqh60yc1DZYAlXpsGgf3WiouQE=";
   };
 
   # disable lto on darwin, cmake cannot find llvm-ar
