From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencode: 2.2.0 -> 2.2.1
Date: Wed, 28 Oct 2026 17:04:55 +0000
Message-ID: <580132.patch.3e662c7cafce@nixpkgs.nixlore.dev>
In-Reply-To: <580132@nixpkgs.nixlore.dev>
References: <580132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580132/commits/3e662c7cafceb2a65f612e1da9dd39f82eb39ad0
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/opencode/compare/v2.2.1...v2.2.1

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.2.1
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index ce028ba814e9..e4aa363c7f8a 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -77,13 +77,13 @@ let
       # NOTE: Required else we get errors that our fixed-output derivation references store paths
       dontFixup = true;
 
-      outputHash = "sha256-BtryMVQsrFXB4XgbLs58FE0mH4EKmwUkJIy/8RfoQN8=";
+      outputHash = "sha256-BLDp8UTu3BEX5sH4RjtGZi5PfQB08Z4dozDNURJ1h9g=";
       outputHashMode = "recursive";
     };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.2.0";
+  version = "2.2.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fIko/sSjsKLbGKmOmi9RxLGIyYQWatvo/ZK0jamIS7Y=";
+    hash = "sha256-7SMutix/nhKC+JgAVq6TbrGLZwqbB+6wSKzTBzLmN1o=";
   };
 
   postPatch =
