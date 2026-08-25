From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] patchelf: set meta.changelog
Date: Tue, 25 Aug 2026 21:22:27 +0000
Message-ID: <556539.patch.2ea5a52a29f4@nixpkgs.nixlore.dev>
In-Reply-To: <556539@nixpkgs.nixlore.dev>
References: <556539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556539/commits/2ea5a52a29f4adeeeb5a1b782139da4825dcc1f7
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/patchelf/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
index 8a7927eb0c8e..30407f42847d 100644
--- a/pkgs/development/tools/misc/patchelf/default.nix
+++ b/pkgs/development/tools/misc/patchelf/default.nix
@@ -28,9 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = stdenv.name == "stdenv-linux";
 
   meta = {
+    changelog = "https://github.com/NixOS/patchelf/blob/${finalAttrs.version}/ChangeLog.md";
+    description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
     homepage = "https://github.com/NixOS/patchelf";
     license = lib.licenses.gpl3Plus;
-    description = "Small utility to modify the dynamic linker and RPATH of ELF executables";
     mainProgram = "patchelf";
     maintainers = [ ];
     platforms = lib.platforms.all;
