From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] zita-convolver: update license
Date: Mon, 22 Dec 2025 03:00:42 +0000
Message-ID: <473151.patch.e23e5b010927@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/e23e5b01092711bd41edcadc53780320e0a7fd08
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8db1570a83ce85b91dca3007caaea6aa98b0dd1)
---
 pkgs/by-name/zi/zita-convolver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zita-convolver/package.nix b/pkgs/by-name/zi/zita-convolver/package.nix
index 6320c11050b8..1ccdbb93220d 100644
--- a/pkgs/by-name/zi/zita-convolver/package.nix
+++ b/pkgs/by-name/zi/zita-convolver/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Convolution library by Fons Adriaensen";
     version = version;
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/downloads/index.html";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.magnetophon ];
     platforms = lib.platforms.linux;
   };
