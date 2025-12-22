From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] zita-convolver: update homepage
Date: Mon, 22 Dec 2025 03:00:43 +0000
Message-ID: <473151.patch.b04894e12815@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/b04894e12815487d0c67c4c7ca9156168c1c64dd
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a218372c38265fc6adaa0073969d287dd25626ca)
---
 pkgs/by-name/zi/zita-convolver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zita-convolver/package.nix b/pkgs/by-name/zi/zita-convolver/package.nix
index 1ccdbb93220d..7d5d07bf3a5f 100644
--- a/pkgs/by-name/zi/zita-convolver/package.nix
+++ b/pkgs/by-name/zi/zita-convolver/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Convolution library by Fons Adriaensen";
     version = version;
-    homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/index.html";
+    homepage = "https://kokkinizita.linuxaudio.org/linuxaudio/index.html";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
