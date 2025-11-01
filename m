From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockattack: 2.9.0 -> 2.10.0 (`cmake-4` support)
Date: Sat, 01 Nov 2025 06:33:57 +0000
Message-ID: <457464.patch.9bc9429f8680@nixpkgs.nixlore.dev>
In-Reply-To: <457464@nixpkgs.nixlore.dev>
References: <457464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457464/commits/9bc9429f8680c7c06d76a5ee21f04a77f9fe4297
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://blockattack.net/2025/10/16/version_2_10_0_released.html
---
 pkgs/by-name/bl/blockattack/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blockattack/package.nix b/pkgs/by-name/bl/blockattack/package.nix
index 5f866a0e7470..aafab547514c 100644
--- a/pkgs/by-name/bl/blockattack/package.nix
+++ b/pkgs/by-name/bl/blockattack/package.nix
@@ -9,6 +9,7 @@
   fetchFromGitHub,
   gettext,
   gitUpdater,
+  libx11,
   ninja,
   physfs,
   pkg-config,
@@ -18,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blockattack";
-  version = "2.9.0";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "blockattack";
     repo = "blockattack-game";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6mPj6A7mYm4CXkSSemNPn1CPkd7+01yr8KvCBM3a5po=";
+    hash = "sha256-sp/D0MSLWV1iV89UULlz8IrP5nmiMv6PsoGf1WM5kGw=";
   };
 
   nativeBuildInputs = [
@@ -43,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_ttf
     SDL2_ttf
     boost
+    libx11
     physfs
   ];
 
