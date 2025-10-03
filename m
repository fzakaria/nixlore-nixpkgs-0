From: "ozwaldorf" <self@ossian.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortanix-sgx-tools: 0.5.1 -> 0.6.1
Date: Fri, 03 Oct 2025 15:41:16 +0000
Message-ID: <448270.patch.ae9d0a646cd9@nixpkgs.nixlore.dev>
In-Reply-To: <448270@nixpkgs.nixlore.dev>
References: <448270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448270/commits/ae9d0a646cd94e1b310fce01c40a1a120fc79ea6
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortanix-sgx-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fortanix-sgx-tools/package.nix b/pkgs/by-name/fo/fortanix-sgx-tools/package.nix
index 7100f5a51aa5..1916af6c65ed 100644
--- a/pkgs/by-name/fo/fortanix-sgx-tools/package.nix
+++ b/pkgs/by-name/fo/fortanix-sgx-tools/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "fortanix-sgx-tools";
-  version = "0.5.1";
+  version = "0.6.1";
   nativeBuildInputs = [
     pkg-config
     protobuf
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ openssl_3 ];
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-F0lZG1neAPVvyOxUtDPv0t7o+ZC+aQRtpFeq55QwcmE=";
+    hash = "sha256-IVkmZs3imzj8uN8kqEzN/Oio3H+Nqzu8ORjARNx1TpQ=";
   };
 
-  cargoHash = "sha256-FNMNHn1M0JzsgFqxXLUU3sEn7VB+YHVsWQCYVSxbUEg=";
+  cargoHash = "sha256-jYd9KRZgdBoVepmV4x4E3Y7h1SzSLv2clB0uPSWv8tE=";
   meta = {
     description = "Tools for building and running enclaves for the Fortanix SGX ABI";
     homepage = "https://github.com/fortanix/rust-sgx";
