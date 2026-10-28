From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencode: 2.1.4 -> 2.2.0
Date: Wed, 28 Oct 2026 17:04:53 +0000
Message-ID: <580132.patch.744d7b7a3369@nixpkgs.nixlore.dev>
In-Reply-To: <580132@nixpkgs.nixlore.dev>
References: <580132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580132/commits/744d7b7a33699704e85160f7f64282dc8e9aa463
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/opencode/compare/v2.1.4...v2.2.0

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.2.0
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 56a8db489710..ce028ba814e9 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -77,13 +77,13 @@ let
       # NOTE: Required else we get errors that our fixed-output derivation references store paths
       dontFixup = true;
 
-      outputHash = "sha256-qV+/BheK62/tUDbbrOWZKpMyRHjiPL/O7e/ziOi7AAQ=";
+      outputHash = "sha256-BtryMVQsrFXB4XgbLs58FE0mH4EKmwUkJIy/8RfoQN8=";
       outputHashMode = "recursive";
     };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.1.4";
+  version = "2.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ggL24qwcafvNzn1g0/UYk1PcHy8OJeLARZSicET10Zo=";
+    hash = "sha256-fIko/sSjsKLbGKmOmi9RxLGIyYQWatvo/ZK0jamIS7Y=";
   };
 
   postPatch =
