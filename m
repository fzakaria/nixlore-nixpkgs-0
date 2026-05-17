From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtkradiant: use gnu17 for build
Date: Sun, 17 May 2026 10:42:31 +0000
Message-ID: <521215.patch.5deac0ff4198@nixpkgs.nixlore.dev>
In-Reply-To: <521215@nixpkgs.nixlore.dev>
References: <521215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521215/commits/5deac0ff4198262b92cfa5a7facc97ceb752032f
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkradiant/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtkradiant/package.nix b/pkgs/by-name/gt/gtkradiant/package.nix
index d27750786c0f..41754b8568f8 100644
--- a/pkgs/by-name/gt/gtkradiant/package.nix
+++ b/pkgs/by-name/gt/gtkradiant/package.nix
@@ -235,7 +235,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   # GCC 14 makes these errors by default
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration -Wno-error=int-conversion";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration -Wno-error=int-conversion -std=gnu17";
 
   desktopItems = [
     (makeDesktopItem {
