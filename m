From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: 1.1.7 -> 1.1.8
Date: Sat, 22 Nov 2025 12:34:18 +0000
Message-ID: <463982.patch.0563e1a579d4@nixpkgs.nixlore.dev>
In-Reply-To: <463982@nixpkgs.nixlore.dev>
References: <463982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463982/commits/0563e1a579d4e9f2afba91c6df4b7dd5bbfad103
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/committed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index bd306fcbdfb4..92a3992d4428 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -9,7 +9,7 @@
   libz,
 }:
 let
-  version = "1.1.7";
+  version = "1.1.8";
 in
 rustPlatform.buildRustPackage {
   pname = "committed";
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage {
     owner = "crate-ci";
     repo = "committed";
     tag = "v${version}";
-    hash = "sha256-8Np7kSLSoZCytQ9RN+kRzUlQa8Lj9F70hbbYNfdgQKI=";
+    hash = "sha256-JjVF2Qv3gcS1bNAlWLDHthOgtX3J36IDEb45hMFlPYw=";
   };
 
-  cargoHash = "sha256-gmB2NXxoD9xc24avjWyEFihVVZN1rPggOGwXz/gaZ1c=";
+  cargoHash = "sha256-W6znChJaDPKdqACDGrVRyEYWKGRinZKLb/21fze2t0c=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     # Until upstream bumps the libz-sys dependency to >= 1.1.15 the build fails on unstable
