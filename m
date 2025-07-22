From: "tuxy" <lastpass7565@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2025-07-07 -> 0-unstable-2025-07-19
Date: Tue, 22 Jul 2025 10:10:18 +0000
Message-ID: <427410.patch.cc0cedc6ff2f@nixpkgs.nixlore.dev>
In-Reply-To: <427410@nixpkgs.nixlore.dev>
References: <427410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427410/commits/cc0cedc6ff2fe1171c50aafc4a928b9d2daf0d9d
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 0aaa5a9cb18f..6100c4270bb3 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -19,14 +19,14 @@
 }:
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2025-07-07";
+  version = "0-unstable-2025-07-21";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "0aeac841b8354806f1c455402edb0815dfe9729e";
-    hash = "sha256-KgFwQSXj5s5WuFboFyKqQRHrzH3ENatqWp0WeHEJgRg=";
+    rev = "5e820b09c31339392c0d03affe7e302251eb073e";
+    hash = "sha256-4RfPX/xVbW0s70ch0GsUsaLrv0khQo4661Q8wJrw9jU=";
   };
 
   dontConfigure = true;
@@ -55,7 +55,7 @@ llvmPackages_20.stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
     python3 xenia-build setup
-    python3 xenia-build build --config=release -j $NIX_BUILD_CORES
+    python3 xenia-build build --config=release
     runHook postBuild
   '';
 
