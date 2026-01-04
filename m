From: "RudiOnTheAir" <newsletter@schwoon.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stereotool: fix libX11 scope
Date: Sun, 04 Jan 2026 16:19:28 +0000
Message-ID: <476889.patch.7e587a288d4a@nixpkgs.nixlore.dev>
In-Reply-To: <476889@nixpkgs.nixlore.dev>
References: <476889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476889/commits/7e587a288d4a25448dcb6e492b07c73609c33b17
X-GitHub-Login: RudiOnTheAir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stereotool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
index 0385929ac866..dda6e2abf870 100644
--- a/pkgs/by-name/st/stereotool/package.nix
+++ b/pkgs/by-name/st/stereotool/package.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    xorg.libX11
+    libX11
     alsa-lib
     bzip2
     zlib
