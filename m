From: "RudiOnTheAir" <newsletter@schwoon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stereotool: fix libx11 scope
Date: Sun, 04 Jan 2026 16:19:27 +0000
Message-ID: <476889.patch.4dc539679f6e@nixpkgs.nixlore.dev>
In-Reply-To: <476889@nixpkgs.nixlore.dev>
References: <476889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476889/commits/4dc539679f6e50da4b79c01cca225719b6c07177
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stereotool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index 1ffb3b2012fe..0385929ac866 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libx11
+    xorg.libX11
     alsa-lib
     bzip2
     zlib
