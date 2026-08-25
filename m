From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-pio: 0.25.6 -> 0.26.0
Date: Tue, 25 Aug 2026 17:53:44 +0000
Message-ID: <556472.patch.f1d75d0313fd@nixpkgs.nixlore.dev>
In-Reply-To: <556472@nixpkgs.nixlore.dev>
References: <556472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556472/commits/f1d75d0313fd6c9e4e28ecc86a6dda3fec432cff
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-pio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-pio/package.nix b/pkgs/by-name/ca/cargo-pio/package.nix
index 35401b374ca2..15ccdf732c08 100644
--- a/pkgs/by-name/ca/cargo-pio/package.nix
+++ b/pkgs/by-name/ca/cargo-pio/package.nix
@@ -5,16 +5,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-pio";
-  version = "0.25.6";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "embuild";
     rev = "cargo-pio-v${finalAttrs.version}";
-    hash = "sha256-YH2CPb3uBlPncd+KkP25xhCVvDB7HDxJuSqWOJ1LT3k=";
+    hash = "sha256-BOkzaJ9GFkrZaXRFXwvECHFSNL091Rf5WZu4f69B6IQ=";
   };
 
-  cargoHash = "sha256-/WBhgPyd5hR3DBYvV8pd7uZb6FeD3yiDe3wOKtyFRG8=";
+  cargoHash = "sha256-S3aoNON25W6IX+2V6AlyJr0gBYD3iikGwfV9+/Mj3zo=";
 
   buildAndTestSubdir = "cargo-pio";
 
