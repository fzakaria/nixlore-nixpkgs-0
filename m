From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] gwyddion: remove explicit file in nativeBuildInputs
Date: Thu, 12 Nov 2026 11:09:17 +0000
Message-ID: <587132.patch.c84cfbd4a9cb@nixpkgs.nixlore.dev>
In-Reply-To: <587132@nixpkgs.nixlore.dev>
References: <587132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587132/commits/c84cfbd4a9cb9da0b80ca06d04746cdf793e6e06
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gwyddion/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 67a1b11fd451..8d03f67fe264 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    file
   ];
 
   buildInputs = [
