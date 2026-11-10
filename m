From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs: add missing depedencies aws-lc and zstd
Date: Tue, 10 Nov 2026 00:17:04 +0000
Message-ID: <585797.patch.a53872fbdc0b@nixpkgs.nixlore.dev>
In-Reply-To: <585797@nixpkgs.nixlore.dev>
References: <585797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585797/commits/a53872fbdc0b796a4da57ab1162c4d1df79c6e66
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopush-rs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index ce4e754939c8..c12ddca10699 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -7,6 +7,8 @@
   stdenv,
   pkg-config,
   cmake,
+  aws-lc,
+  zstd,
   openssl,
   libffi,
   grpc,
@@ -72,6 +74,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
+    zstd
     openssl
     libffi
     grpc
