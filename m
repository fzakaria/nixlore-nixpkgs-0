From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speechd: build python library
Date: Mon, 19 Oct 2026 18:22:46 +0000
Message-ID: <576062.patch.c92df9c42a5e@nixpkgs.nixlore.dev>
In-Reply-To: <576062@nixpkgs.nixlore.dev>
References: <576062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576062/commits/c92df9c42a5ed6d30e643f1bbdf7d727a9e5c545
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes 75f645ed324881bf4e106e392f5d48688b588c13
---
 pkgs/by-name/sp/speechd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index bf6b7304bf7f..ccd086d62595 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     itstool
     texinfo
+    python3Packages.python
     python3Packages.wrapPython
   ];
 
@@ -87,7 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     libsndfile
     libao
     libpulseaudio
-    python3Packages.python
   ]
   ++ lib.optionals withSystemd [
     systemdLibs
