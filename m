From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.textual-textarea: 0.18.1 -> 0.18.2
Date: Wed, 02 Sep 2026 21:18:35 +0000
Message-ID: <559291.patch.a7fb6a6d54c4@nixpkgs.nixlore.dev>
In-Reply-To: <559291@nixpkgs.nixlore.dev>
References: <559291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559291/commits/a7fb6a6d54c48d28a576f088b1d13e908722992b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/textual-textarea/compare/v0.18.1...v0.18.2

Changelog: https://github.com/tconbeer/textual-textarea/releases/tag/v0.18.2
---
 pkgs/development/python-modules/textual-textarea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index e6dfd203e89b..c1ccf1f9aa6b 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-textarea";
-  version = "0.18.1";
+  version = "0.18.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tconbeer";
     repo = "textual-textarea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ixSzT6Mxh7n7pLlXnb9y2XJoSUwcETpJ9qylON0NxIo=";
+    hash = "sha256-tOxn0IWG2Nq+Ud3myCO0eUmKxc+WbKLRKAx2RbyaH7o=";
   };
 
   build-system = [ hatchling ];
