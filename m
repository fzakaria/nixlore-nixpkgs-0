From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bazel: 0.17.0 -> 0.18.0
Date: Mon, 24 Aug 2026 21:18:25 +0000
Message-ID: <556216.patch.7cfccc3323bb@nixpkgs.nixlore.dev>
In-Reply-To: <556216@nixpkgs.nixlore.dev>
References: <556216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556216/commits/7cfccc3323bb93bd9cdf846a7b00dc0de9d4ca81
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bazel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bazel/package.nix b/pkgs/by-name/ca/cargo-bazel/package.nix
index 4b206b6c04d6..5756bd517901 100644
--- a/pkgs/by-name/ca/cargo-bazel/package.nix
+++ b/pkgs/by-name/ca/cargo-bazel/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bazel";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-KWcxZxzDbiBfBpr37M6HoqHMCYXq6sTVxU9KR3PIiJc=";
+    hash = "sha256-yPMos/V7OjAPJWoivLlatqhbsJzbvsxUf0pTDf4JxFg=";
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin libz;
 
-  cargoHash = "sha256-wNsGggyKL6CyldPsNADwGKm3HGfxQwjCCOdgzWcAx4g=";
+  cargoHash = "sha256-F55vjMNNPB+d0VdP7HySDCnb3DidhUS9wZwCn8e4J6A=";
 
   # `test_data` is explicitly excluded from the package published to crates.io, so tests cannot be run
   doCheck = false;
