From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: remove unused pcre dependency
Date: Sat, 27 Jun 2026 18:45:41 +0000
Message-ID: <536091.patch.5b383d2b43cc@nixpkgs.nixlore.dev>
In-Reply-To: <536091@nixpkgs.nixlore.dev>
References: <536091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536091/commits/5b383d2b43cca06b3cef10931215bbbc1a4b28a1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcre was unused. Checked both cmake log and diffoscoped the output,
the package stayed the exact same (excluding changed store paths).
---
 pkgs/by-name/do/dolphin-emu-primehack/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 78a2f375b132..53d0363ffe9a 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -29,7 +29,6 @@
   mbedtls,
   miniupnpc,
   openal,
-  pcre,
   portaudio,
   readline,
   SDL2,
@@ -99,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     mbedtls
     miniupnpc
     openal
-    pcre
     portaudio
     qt6.qtbase
     qt6.qtsvg
