From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] syncstorage-rs: 0.23.3 -> 0.24.0
Date: Wed, 18 Nov 2026 00:11:10 +0000
Message-ID: <589699.patch.85e5f69d3848@nixpkgs.nixlore.dev>
In-Reply-To: <589699@nixpkgs.nixlore.dev>
References: <589699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589699/commits/85e5f69d3848a5836de9879dfd8bc6fe62c2d58b
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index 0d0616ad6948..da1490b31b1a 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -33,7 +33,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syncstorage-rs";
-  version = "0.23.3";
+  version = "0.24.0";
 
   __structuredAttrs = true;
 
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "syncstorage-rs";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-d0rA/bWuo4gXvqI2inlvRI9NBP6ZRNSwLPkszNIkmhE=";
+    hash = "sha256-VPU1opX2Bv1BqMBbXfQgEq0pCTC9vOkBFNWdiw24CTg=";
   };
 
   nativeBuildInputs = [
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ pyFxADeps ]}
   '';
 
-  cargoHash = "sha256-BJ5+6o57WlwsTerKCmOPXATPHQfjr5cRYMbqC8CIPg0=";
+  cargoHash = "sha256-8SxJ1K3fk+gWqt8xZsk/8L1cv1G1uDssYK0wcSzF7cA=";
 
   # almost all tests need a DB to test against
   doCheck = false;
