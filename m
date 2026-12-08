From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-shadercross: 0-unstable-2026-09-03 -> 0-unstable-2026-12-02
Date: Tue, 08 Dec 2026 18:53:20 +0000
Message-ID: <599533.patch.c5e659c719a8@nixpkgs.nixlore.dev>
In-Reply-To: <599533@nixpkgs.nixlore.dev>
References: <599533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599533/commits/c5e659c719a83423ce891c79e3e28bad371e46a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-shadercross/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
index 98a3c1486fd9..9a1fd2150f16 100644
--- a/pkgs/by-name/sd/sdl3-shadercross/package.nix
+++ b/pkgs/by-name/sd/sdl3-shadercross/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-shadercross";
-  version = "0-unstable-2026-09-03";
+  version = "0-unstable-2026-12-02";
 
   outputs = [
     "out"
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_shadercross";
-    rev = "1ff05bec573988a98ef9e0260b4da44f512b8367";
-    hash = "sha256-JxQzUzWrkcenqTGd2cGs1oIpddJi8uEuyAGQVkcfhPE=";
+    rev = "44d743a8035bb1fb888ffd86c3b1ec30d4ddb2a6";
+    hash = "sha256-US4h/kiJNgV8t4O1NlGFRpiDISAEpwrCJr7GCFG/Bbg=";
   };
 
   strictDeps = true;
