From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otb: 10.0-unstable-2025-12-11 -> 10.0-unstable-2026-07-15
Date: Thu, 30 Jul 2026 07:58:39 +0000
Message-ID: <547344.patch.0de4f48a3a8c@nixpkgs.nixlore.dev>
In-Reply-To: <547344@nixpkgs.nixlore.dev>
References: <547344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547344/commits/0de4f48a3a8cc4f6795cdf917d5b7a548d88d43d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otb/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
index 18daaa405904..5620854ac0cf 100644
--- a/pkgs/by-name/ot/otb/package.nix
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -1,5 +1,6 @@
 {
   cmake,
+  fetchFromGitLab,
   fetchFromGitHub,
   fetchpatch,
   makeWrapper,
@@ -227,13 +228,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "otb";
-  version = "10.0-unstable-2025-12-11";
+  version = "10.0-unstable-2026-07-15";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitLab {
+    domain = "gitlab.orfeo-toolbox.org";
     owner = "orfeotoolbox";
     repo = "otb";
-    rev = "2dd72c102a0a95794c0cc3e7da1843bc67537f6e";
-    hash = "sha256-dLphF4h/QkO/lSVEmVUPuRRGDU5SRhNLoxXxHWpINbU=";
+    rev = "daf49d0c7c986836e81f773d4eda02c4ef3221e8";
+    hash = "sha256-gJGputmmWGgPf1kyMTZ3p953IxhZg8AtNQVdqPMbZMY=";
   };
 
   patches = [
