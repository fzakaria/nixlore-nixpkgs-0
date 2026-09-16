From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.textual-textarea: 0.18.2 -> 0.18.4
Date: Wed, 16 Sep 2026 17:15:13 +0000
Message-ID: <563969.patch.8279d1eafed1@nixpkgs.nixlore.dev>
In-Reply-To: <563969@nixpkgs.nixlore.dev>
References: <563969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563969/commits/8279d1eafed13a21843d99a48e6f60f54c190aa8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tconbeer/textual-textarea/compare/v0.18.2...v0.18.4

Changelog: https://github.com/tconbeer/textual-textarea/releases/tag/v0.18.4
---
 pkgs/development/python-modules/textual-textarea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textual-textarea/default.nix b/pkgs/development/python-modules/textual-textarea/default.nix
index c1ccf1f9aa6b..f51a136caeb5 100644
--- a/pkgs/development/python-modules/textual-textarea/default.nix
+++ b/pkgs/development/python-modules/textual-textarea/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "textual-textarea";
-  version = "0.18.2";
+  version = "0.18.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "tconbeer";
     repo = "textual-textarea";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tOxn0IWG2Nq+Ud3myCO0eUmKxc+WbKLRKAx2RbyaH7o=";
+    hash = "sha256-gZHxIvN3jDVWchctI6P/gv9qG3A0McGfeaI1AaeW2X0=";
   };
 
   build-system = [ hatchling ];
