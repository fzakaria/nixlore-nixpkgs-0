From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tic-80: 1.1-unstable-2025-10-21 -> 1.1-unstable-2025-12-30
Date: Wed, 07 Jan 2026 18:57:03 +0000
Message-ID: <477834.patch.2778a876c474@nixpkgs.nixlore.dev>
In-Reply-To: <477834@nixpkgs.nixlore.dev>
References: <477834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477834/commits/2778a876c47463f3f345eebc6b502bd5db7d297c
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #465083.
---
 pkgs/by-name/ti/tic-80/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
index 82e08012f082..1c9cf9c3184c 100644
--- a/pkgs/by-name/ti/tic-80/package.nix
+++ b/pkgs/by-name/ti/tic-80/package.nix
@@ -21,7 +21,7 @@
 }:
 let
   # git rev-list HEAD --count
-  revision = "3042";
+  revision = "3049";
   year = "2025";
 in
 
@@ -29,18 +29,18 @@ stdenv.mkDerivation {
   pname = "tic-80";
   # use an untagged version until upstream tags a new version. We want
   # 'PREFER_SYSTEM_LIBRARIES', and without it tic-80 won't build
-  version = "1.1-unstable-2025-10-21";
+  version = "1.1-unstable-2025-12-30";
 
   src = fetchFromGitHub {
     owner = "nesbox";
     repo = "TIC-80";
-    rev = "a2c875f7275541e7724199ce8e504fb578b819a6";
+    rev = "881828910e77c799c1a6894cadc2d05a5c2f3f70";
     # TIC-80 vendors its dependencies as submodules. For the following dependencies,
     # there are no (or no compatible) packages in nixpkgs yet, so we use the vendored
     # ones as a fill-in: wasm, squirrel, pocketpy, argparse, naett,
     # sdlgpu, mruby.
     fetchSubmodules = true;
-    hash = "sha256-S/v1WHrvVndW4qHFWRJc3dcQkjw5vCU1/mN0PW9Wfkc=";
+    hash = "sha256-bqLVoLJpT62k9d+WZUgIu4ClcJNUvURB7j+NE/fzWNk=";
   };
 
   # TIC-80 tries to determine the revision part of the version using its Git history.
