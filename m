From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: 1.2.12-unstable-2026-09-29 -> 1.2.12-unstable-2026-10-10
Date: Tue, 13 Oct 2026 03:57:34 +0000
Message-ID: <573478.patch.0966fc9997de@nixpkgs.nixlore.dev>
In-Reply-To: <573478@nixpkgs.nixlore.dev>
References: <573478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573478/commits/0966fc9997def3e8204956c081965eb18665a3fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 7a864a4ec416..541ff986e6d0 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-09-29";
+  version = "1.2.12-unstable-2026-10-10";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "31fe14e9043e1a19caa42dce744b06bc0b648a56";
-    hash = "sha256-RnrPiMyxvNMb0XEvtcUA//+/gJ85sxFyapyoNBlIgG0=";
+    rev = "4936c70895f464e68941fc9dbf097bfb4579475a";
+    hash = "sha256-d0hkBnZw+sm7v5zXztGwZXkeJYmKFVUtouORc4FqSHg=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
