From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-outdated: add missing sqlite dependency
Date: Sat, 07 Nov 2026 10:49:48 +0000
Message-ID: <584376.patch.99566a60ff3b@nixpkgs.nixlore.dev>
In-Reply-To: <584376@nixpkgs.nixlore.dev>
References: <584376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584376/commits/99566a60ff3b49b22626beb3968c90d77d32c769
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-outdated/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-outdated/package.nix b/pkgs/by-name/ca/cargo-outdated/package.nix
index 8568448ec723..e567b6d26174 100644
--- a/pkgs/by-name/ca/cargo-outdated/package.nix
+++ b/pkgs/by-name/ca/cargo-outdated/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   libgit2,
   openssl,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-outdated";
@@ -26,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libgit2
     openssl
+    sqlite
   ];
 
   meta = {
