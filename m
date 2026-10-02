From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.textual-textarea: 0.18.4 -> 0.18.5
Date: Fri, 02 Oct 2026 11:03:46 +0000
Message-ID: <569399.patch.6272e3b3c6ae@nixpkgs.nixlore.dev>
In-Reply-To: <569399@nixpkgs.nixlore.dev>
References: <569399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569399/commits/6272e3b3c6ae7653ad7d8cffe2ee610403921c94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/textual-textarea/compare/v0.18.4...v0.18.5

Changelog: https://github.com/tconbeer/textual-textarea/releases/tag/v0.18.5
---
 pkgs/development/python-modules/textual-textarea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index f51a136caeb5..9eab850cb4dd 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-textarea";
-  version = "0.18.4";
+  version = "0.18.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tconbeer";
     repo = "textual-textarea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gZHxIvN3jDVWchctI6P/gv9qG3A0McGfeaI1AaeW2X0=";
+    hash = "sha256-Te4CJHRavdaQuSPhmR2KhuLJL1dASC30b2r0MiiCy0g=";
   };
 
   build-system = [ hatchling ];
