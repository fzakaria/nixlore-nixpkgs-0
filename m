From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] dxvk_1: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:24 +0000
Message-ID: <443874.patch.5ee535ac91b4@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/5ee535ac91b4f466280da52b9148568e5955576a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dx/dxvk_1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dx/dxvk_1/package.nix b/pkgs/by-name/dx/dxvk_1/package.nix
index 889a037eb501..cdef03a778f5 100644
--- a/pkgs/by-name/dx/dxvk_1/package.nix
+++ b/pkgs/by-name/dx/dxvk_1/package.nix
@@ -6,7 +6,7 @@
   glslang,
   meson,
   ninja,
-  windows,
+  windowsPackages,
   enableMoltenVKCompat ? false,
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
   ];
-  buildInputs = [ windows.pthreads ];
+  buildInputs = [ windowsPackages.pthreads ];
 
   mesonBuildType = "release";
 
