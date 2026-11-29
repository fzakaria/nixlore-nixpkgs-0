From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xenia-canary: 0-unstable-2026-11-08 -> 0-unstable-2026-11-29
Date: Sun, 29 Nov 2026 11:47:44 +0000
Message-ID: <594998.patch.19124c9d5b5e@nixpkgs.nixlore.dev>
In-Reply-To: <594998@nixpkgs.nixlore.dev>
References: <594998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594998/commits/19124c9d5b5e6cb404c855fcc626eb89e606eb2e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xe/xenia-canary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index e29978b98af5..b8f3d050c0d6 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -3,7 +3,7 @@
   python3,
   gtk3,
   lz4,
-  SDL2,
+  sdl3,
   pkg-config,
   vulkan-loader,
   ninja,
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "cf206a3bdc4ffdfb22dbcfda99f777ab8d286f1d";
-    hash = "sha256-TOABxKnU5zLryNDXjKVM79g7WgYSWJ7zNYBSza7lp+g=";
+    rev = "1650ca70437245b312d24af5a1bd7d415e73297b";
+    hash = "sha256-9OnU7h3qeEbwRP4N65COOi1w94MnZMOXbyab21dIh5M=";
   };
 
   dontConfigure = true;
@@ -67,7 +67,7 @@ llvmPackages_20.stdenv.mkDerivation {
   buildInputs = [
     gtk3
     lz4
-    SDL2
+    sdl3
   ];
 
   buildPhase = ''
