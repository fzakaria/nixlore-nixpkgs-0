From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] impactor: 2.7.2 -> 2.7.3
Date: Tue, 17 Nov 2026 02:51:01 +0000
Message-ID: <589289.patch.bbb39b677cb0@nixpkgs.nixlore.dev>
In-Reply-To: <589289@nixpkgs.nixlore.dev>
References: <589289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589289/commits/bbb39b677cb03ffa2a2acb5707af4e3236b1675c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impactor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
index d46c4a38cf1f..1ef91f86c67f 100644
--- a/pkgs/by-name/im/impactor/package.nix
+++ b/pkgs/by-name/im/impactor/package.nix
@@ -18,7 +18,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "impactor";
-  version = "2.7.2";
+  version = "2.7.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,10 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "claration";
     repo = "Impactor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v6j0nC4PSoRhAc6kszD3dZX9cb2FfP2AX181FoNmGyE=";
+    hash = "sha256-AoD7Vv/aH5E5WKea9CGckTPAbZtcBq5tDpmSNuDmEGo=";
   };
 
-  cargoHash = "sha256-QKvimqfNK9M2FV5ddVhjow0go/NxrQRuHpDYt7UG5zI=";
+  cargoHash = "sha256-PrH0zoeUvRx/mKguce69xuMvoH/UFOA107exBkgqeew=";
   doCheck = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
