From: =?utf-8?q?C=C3=A9sar_Gonz=C3=A1lez_Gir=C3=B3n?= <ipog71@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altus: 5.7.2 -> 5.8.0
Date: Wed, 13 May 2026 00:12:29 +0000
Message-ID: <519588.patch.83d80c9a4b82@nixpkgs.nixlore.dev>
In-Reply-To: <519588@nixpkgs.nixlore.dev>
References: <519588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519588/commits/83d80c9a4b82cbe49e15f8e28dd325a854fbc650
X-GitHub-Login: Gambled23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altus/package.nix b/pkgs/by-name/al/altus/package.nix
index c0ed153c0a47..6b089dcdad8e 100644
--- a/pkgs/by-name/al/altus/package.nix
+++ b/pkgs/by-name/al/altus/package.nix
@@ -7,12 +7,12 @@
 
 let
   pname = "altus";
-  version = "5.7.2";
+  version = "5.8.0";
 
   src = fetchurl {
     name = "altus-${version}.AppImage";
     url = "https://github.com/amanharwara/altus/releases/download/${version}/Altus-${version}.AppImage";
-    hash = "sha256-sB4ONFLTNN2Dd3LIVtpXIGTyHDFcXako7nlKxzNEOtA=";
+    hash = "sha256-1cdjhrpzsl5m6h2f15bl0vaczw9ynd91p95vjydk4k5wcf2l03ac";
   };
 
   appimageContents = appimageTools.extractType2 {
