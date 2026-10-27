From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: 0-unstable-2026-10-09 -> 0-unstable-2026-10-26
Date: Tue, 27 Oct 2026 06:26:21 +0000
Message-ID: <579554.patch.86aa3a694229@nixpkgs.nixlore.dev>
In-Reply-To: <579554@nixpkgs.nixlore.dev>
References: <579554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579554/commits/86aa3a6942290763a05a022794cebd6dc2c54e66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvgm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index d889c2067af2..9fa6de74b919 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -38,13 +38,13 @@ assert enableTools -> enableAudio && enableEmulation && enableLibplayer;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvgm";
-  version = "0-unstable-2026-10-09";
+  version = "0-unstable-2026-10-26";
 
   src = fetchFromGitHub {
     owner = "ValleyBell";
     repo = "libvgm";
-    rev = "a6eed945ecf4e5a25cf82004779c6f7e4fd5c319";
-    hash = "sha256-GszyDqml6ey0M5IUksWCjnRJ6tzt9o+rzBbW/6KOrwo=";
+    rev = "61b62d64455e039de2a1d01498afa9e9b5f1cb88";
+    hash = "sha256-1E/kLQ58qmhXUBfHJ2mh89fl3y0pn8SI/PGe/N58bDg=";
   };
 
   outputs = [
