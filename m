From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/51] default-crate-overrides: nettle-sys: pin nettle_3
Date: Mon, 07 Dec 2026 22:58:06 +0000
Message-ID: <598990.patch.434396ffd6da@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/434396ffd6da183a767a5ca1468294d1232d2fce
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default-crate-overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index bd7f36d12a48..5b87531afed2 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -32,7 +32,7 @@
   libtool,
   linux-pam,
   llvmPackages,
-  nettle,
+  nettle_3,
   openssl,
   pango,
   pkg-config,
@@ -277,7 +277,7 @@
   nettle-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [
-      nettle
+      nettle_3
       clang
     ];
     LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
