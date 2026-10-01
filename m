From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_mixer: 1.2.12-unstable-2026-09-12 -> 1.2.12-unstable-2026-09-29
Date: Thu, 01 Oct 2026 19:23:48 +0000
Message-ID: <569140.patch.a6830c52974b@nixpkgs.nixlore.dev>
In-Reply-To: <569140@nixpkgs.nixlore.dev>
References: <569140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569140/commits/a6830c52974b60926f6492d21d6a2862cf4f8668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_mixer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index a9c65e7dd003..7a864a4ec416 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL_mixer";
-  version = "1.2.12-unstable-2026-09-12";
+  version = "1.2.12-unstable-2026-09-29";
 
   # word of caution: while there is a somewhat maintained SDL-1.2 branch on
   # https://github.com/libsdl-org/SDL_mixer, it switches from smpeg to mpg123 which
@@ -31,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_mixer";
-    rev = "98c1b9615ee7507dbdd30c4fe3b907cc58800064";
-    hash = "sha256-FwDwUPLzuOlokKP91w8dF/BJPG2rFIlgn5kR6Tka0ws=";
+    rev = "31fe14e9043e1a19caa42dce744b06bc0b648a56";
+    hash = "sha256-RnrPiMyxvNMb0XEvtcUA//+/gJ85sxFyapyoNBlIgG0=";
   };
 
   # Upstream does an okay job bumping these vendor dependencies, and we don't use them in nix anyways.
