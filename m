From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.torchrl: 0.14.0 -> 0.14.1
Date: Mon, 12 Oct 2026 09:11:00 +0000
Message-ID: <573118.patch.690044327647@nixpkgs.nixlore.dev>
In-Reply-To: <573118@nixpkgs.nixlore.dev>
References: <573118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573118/commits/69004432764763c8e33c59a6a293321da270444e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/rl/compare/v0.14.0...v0.14.1

Changelog: https://github.com/pytorch/rl/releases/tag/v0.14.1
---
 pkgs/development/python-modules/torchrl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 684c08100044..6e215163b6e7 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -78,7 +78,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "torchrl";
-  version = "0.14.0";
+  version = "0.14.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pytorch";
     repo = "rl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ATfvAobn9MjY+PHY7xY+iPztyKBZ5YpGXL1ZCzgvQXc=";
+    hash = "sha256-axHSuYjCHmV2MR/bpqDiiJZ/c+/0POIz4rKmA4RVsT0=";
   };
 
   postPatch = ''
