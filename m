From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncstorage-rs: 0.24.0 -> 0.25.2
Date: Wed, 25 Nov 2026 19:36:21 +0000
Message-ID: <593247.patch.797354b5fe2a@nixpkgs.nixlore.dev>
In-Reply-To: <593247@nixpkgs.nixlore.dev>
References: <593247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593247/commits/797354b5fe2a91a68dbee73bb64ce99c2abd554a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index 03ca3f6ee775..213572b6f2c9 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -34,7 +34,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syncstorage-rs";
-  version = "0.24.0";
+  version = "0.25.2";
 
   __structuredAttrs = true;
 
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "syncstorage-rs";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-VPU1opX2Bv1BqMBbXfQgEq0pCTC9vOkBFNWdiw24CTg=";
+    hash = "sha256-qTE1e74yVDSaeROy06zhkM72mNnBe9p8jlxMb+VT4Ac=";
   };
 
   nativeBuildInputs = [
@@ -84,7 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ pyFxADeps ]}
   '';
 
-  cargoHash = "sha256-8SxJ1K3fk+gWqt8xZsk/8L1cv1G1uDssYK0wcSzF7cA=";
+  cargoHash = "sha256-NuADTFpnM/OFuC7o83YX6QEWt8Daa2NLhB+arD7G+4Q=";
 
   # almost all tests need a DB to test against
   doCheck = false;
