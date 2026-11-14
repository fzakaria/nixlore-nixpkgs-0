From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayle: use system sqlite
Date: Sat, 14 Nov 2026 22:52:26 +0000
Message-ID: <588385.patch.ac9f11f49cec@nixpkgs.nixlore.dev>
In-Reply-To: <588385@nixpkgs.nixlore.dev>
References: <588385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588385/commits/ac9f11f49cec3a6e035ce1bb25da2250a9995b78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41ae85827bcddee6c26b79e8b0f6090bf7a3da7f)
---
 pkgs/by-name/wa/wayle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index ea294aeccc77..1e1d996c9498 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -16,6 +16,7 @@
   pkg-config,
   rustPlatform,
   stdenv,
+  sqlite,
   udev,
   wrapGAppsHook4,
 }:
@@ -50,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Not sure why ".dev" is needed here, but CMake doesn't find libxkbcommon otherwise
     libxkbcommon.dev
     pixman
+    sqlite
     udev
 
     # for generating libcava bindings
