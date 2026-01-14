From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: move uninsane from ci/OWNERS to maintainers
Date: Wed, 14 Jan 2026 10:15:14 +0000
Message-ID: <479992.patch.d8ce1eaaf9a6@nixpkgs.nixlore.dev>
In-Reply-To: <479992@nixpkgs.nixlore.dev>
References: <479992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479992/commits/d8ce1eaaf9a6247582ab237688bb12eaff99aa5f
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                 | 4 ----
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 1 +
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 364f759d8e4f..93fc4a0f2745 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -374,10 +374,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # LuaPackages
 /pkgs/development/lua-modules         @NixOS/lua
 
-# mpvScripts
-/pkgs/by-name/mp/mpv/scripts     @uninsane
-/pkgs/by-name/mp/mpv/scripts.nix @uninsane
-
 # Neovim
 /pkgs/applications/editors/neovim      @NixOS/neovim
 
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 52a21ac4a12e..80193dc6af98 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -327,6 +327,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "mpv";
     maintainers = with lib.maintainers; [
+      colinsane
       fpletz
       SchweGELBin
     ];
