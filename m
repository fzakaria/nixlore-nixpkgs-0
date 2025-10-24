From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: Enable bootstrap on powerpc64le-unknown-linux-musl
Date: Fri, 24 Oct 2025 08:59:25 +0000
Message-ID: <455174.patch.8cf7fbde4824@nixpkgs.nixlore.dev>
In-Reply-To: <455174@nixpkgs.nixlore.dev>
References: <455174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455174/commits/8cf7fbde4824d83109e5c5d0d29c0c23a41632ee
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Official tarballs for this target have been built since version 1.85.0.

Link: https://github.com/rust-lang/rust/pull/133801
---
 pkgs/development/compilers/rust/1_89.nix        | 1 +
 pkgs/development/compilers/rust/print-hashes.sh | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/1_89.nix b/pkgs/development/compilers/rust/1_89.nix
index 768d02987ff3..c84289c03c85 100644
--- a/pkgs/development/compilers/rust/1_89.nix
+++ b/pkgs/development/compilers/rust/1_89.nix
@@ -74,6 +74,7 @@ import ./default.nix
       aarch64-apple-darwin = "87baeb57fb29339744ac5f99857f0077b12fa463217fc165dfd8f77412f38118";
       powerpc64-unknown-linux-gnu = "30d97f8d757c6ff171815c8af36eed85e44401a58c5e04f25b721c7776ed8337";
       powerpc64le-unknown-linux-gnu = "80db8e203357a050780fb8a2cdc027b81d5ae1634fa999c3be69cf8a2e10bbf6";
+      powerpc64le-unknown-linux-musl = "88d370dec3c382db9f1227822c725bab88621904c60f8f950745fa2e903264a4";
       riscv64gc-unknown-linux-gnu = "3885629641fd670e50c9e6553bdc6505457ef2163757a27dbf33fbc6351b2161";
       s390x-unknown-linux-gnu = "696dad74886467a5092ee8bd2265aaab85039fc563803166966c7cae389e2ef7";
       loongarch64-unknown-linux-gnu = "171696c45e4a91ccf17a239f00d5a3a8bbd40125d7a274506e1630423d714bec";
diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
index 42dbbc340273..44df681237c4 100755
--- a/pkgs/development/compilers/rust/print-hashes.sh
+++ b/pkgs/development/compilers/rust/print-hashes.sh
@@ -19,6 +19,7 @@ PLATFORMS=(
   aarch64-apple-darwin
   powerpc64-unknown-linux-gnu
   powerpc64le-unknown-linux-gnu
+  powerpc64le-unknown-linux-musl
   riscv64gc-unknown-linux-gnu
   s390x-unknown-linux-gnu
   loongarch64-unknown-linux-gnu
