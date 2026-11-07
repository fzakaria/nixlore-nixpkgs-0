From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayle: use system sqlite
Date: Sat, 07 Nov 2026 22:21:45 +0000
Message-ID: <584719.patch.41ae85827bcd@nixpkgs.nixlore.dev>
In-Reply-To: <584719@nixpkgs.nixlore.dev>
References: <584719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584719/commits/41ae85827bcddee6c26b79e8b0f6090bf7a3da7f
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayle/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index c2b06bf57696..20318805136e 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -16,6 +16,7 @@
   pkg-config,
   rustPlatform,
   stdenv,
+  sqlite,
   udev,
   wrapGAppsHook4,
   writableTmpDirAsHomeHook,
@@ -50,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Not sure why ".dev" is needed here, but CMake doesn't find libxkbcommon otherwise
     libxkbcommon.dev
     pixman
+    sqlite
     udev
 
     # for generating libcava bindings
