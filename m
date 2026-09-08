From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen-unwrapped: 0.72.1 -> 0.73.2
Date: Tue, 08 Sep 2026 00:29:45 +0000
Message-ID: <561100.patch.247515b97c98@nixpkgs.nixlore.dev>
In-Reply-To: <561100@nixpkgs.nixlore.dev>
References: <561100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561100/commits/247515b97c98317455e6be06279f5a2621c4a28b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bindgen/unwrapped.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/bindgen/unwrapped.nix b/pkgs/development/tools/rust/bindgen/unwrapped.nix
index 74fb790d56cb..a8fdaa5edf12 100644
--- a/pkgs/development/tools/rust/bindgen/unwrapped.nix
+++ b/pkgs/development/tools/rust/bindgen/unwrapped.nix
@@ -11,15 +11,15 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rust-bindgen-unwrapped";
-  version = "0.72.1";
+  version = "0.73.2";
 
   src = fetchCrate {
     pname = "bindgen-cli";
     inherit version;
-    hash = "sha256-rhdQZcnlqVSUqvFDg0Scs1+DHGcKyazeS5H9HH7u8Fk=";
+    hash = "sha256-9RAgvrLO0Z2pu89ANmsolZjpNuRkm1jwxtXsNzpGi6w=";
   };
 
-  cargoHash = "sha256-YNpqVB+zdZ76Av2L+yQuBrxKvNML9+3H7ES4+7mED0E=";
+  cargoHash = "sha256-BRHAzgSbBYSJKThws/RcbCqwnNBbdzC7O8hHcdlguPo=";
 
   preConfigure = ''
     export LIBCLANG_PATH="${lib.getLib clang.cc}/lib"
