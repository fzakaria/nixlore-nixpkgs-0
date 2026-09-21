From: =?utf-8?q?Bj=C3=B8rnar_Hausken?= <bjornar.hausken@groupm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wprs: 0-unstable-2025-09-05 -> 0-unstable-2026-08-31
Date: Mon, 21 Sep 2026 08:46:32 +0000
Message-ID: <565461.patch.b2d0c2f5cfc4@nixpkgs.nixlore.dev>
In-Reply-To: <565461@nixpkgs.nixlore.dev>
References: <565461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565461/commits/b2d0c2f5cfc496252bdafceffa17da61655b5dfb
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wprs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
index dd349cca0c22..858f902228bb 100644
--- a/pkgs/by-name/wp/wprs/package.nix
+++ b/pkgs/by-name/wp/wprs/package.nix
@@ -10,13 +10,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "wprs";
-  version = "0-unstable-2025-09-05";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "wayland-transpositor";
     repo = "wprs";
-    rev = "1eb482e0f80cc84a3ee55f7cda99df9bea6573af";
-    hash = "sha256-+m0gXQQa2NkUFNXfGPCwHTlyTFOw1nfjrUBgSD5iGMo=";
+    rev = "12b864dc5b308e63edede4714f664afa88507fce";
+    hash = "sha256-fWJlXMY0tKGmpdG/9vcz7Kc0ckucWHLS2kcUU7r3fwc=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage {
     (python3.withPackages (pp: with pp; [ psutil ]))
   ];
 
-  cargoHash = "sha256-krrVgdoCcW3voSiQAoWsG+rPf1HYKbuGhplhn21as2c=";
+  cargoHash = "sha256-khU7SfEfEIlRqI0bFxP57cVUxoIBRso7o0Rw+i2MtSc=";
 
   env.RUSTFLAGS = "-C target-feature=+avx2"; # only works on x86 systems supporting AVX2
 
