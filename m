From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nugget-doom: add woof-doom matching libs
Date: Fri, 09 Oct 2026 21:48:59 +0000
Message-ID: <572264.patch.6274ecc73e09@nixpkgs.nixlore.dev>
In-Reply-To: <572264@nixpkgs.nixlore.dev>
References: <572264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572264/commits/6274ecc73e0996a0ccbba2ae08d12c93ab151d81
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nugget-doom/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nu/nugget-doom/package.nix b/pkgs/by-name/nu/nugget-doom/package.nix
index 775093442237..a9cb83ca4d9f 100644
--- a/pkgs/by-name/nu/nugget-doom/package.nix
+++ b/pkgs/by-name/nu/nugget-doom/package.nix
@@ -8,9 +8,12 @@
   fluidsynth,
   libebur128,
   libsndfile,
+  libspng,
   libxmp,
+  miniz,
   nix-update-script,
   openal,
+  pkg-config,
   python3,
   sdl3,
   versionCheckHook,
@@ -34,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     python3
   ];
 
@@ -42,7 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     fluidsynth
     libebur128
     libsndfile
+    libspng
     libxmp
+    miniz
     openal
     yyjson
   ]
