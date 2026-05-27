From: "Shuni" <me@shuni.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.importCargoLock: use static.crates.io
Date: Wed, 27 May 2026 19:49:55 +0000
Message-ID: <524986.patch.3add8252dbd5@nixpkgs.nixlore.dev>
In-Reply-To: <524986@nixpkgs.nixlore.dev>
References: <524986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524986/commits/3add8252dbd590078c2d720c0db9eac191e79c74
X-GitHub-Login: shuni64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/import-cargo-lock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index ded382f42247..46bb720f6adc 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -130,7 +130,7 @@ let
     };
 
   registries = {
-    "https://github.com/rust-lang/crates.io-index" = "https://crates.io/api/v1/crates";
+    "https://github.com/rust-lang/crates.io-index" = "https://static.crates.io/crates";
   }
   // extraRegistries;
 
