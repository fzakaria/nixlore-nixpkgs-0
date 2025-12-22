From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] zita-convolver: remove superfluous metadata
Date: Mon, 22 Dec 2025 03:00:44 +0000
Message-ID: <473151.patch.2a8a3ce0945f@nixpkgs.nixlore.dev>
In-Reply-To: <473151@nixpkgs.nixlore.dev>
References: <473151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473151/commits/2a8a3ce0945f8a88545484b6542c182333a7f549
X-GitHub-Login: jakubrpawlowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64b2192a40b0fa447df61f1d56961a8759c654a9)
---
 pkgs/by-name/zi/zita-convolver/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zi/zita-convolver/package.nix b/pkgs/by-name/zi/zita-convolver/package.nix
index 7d5d07bf3a5f..5a2d0f923e90 100644
--- a/pkgs/by-name/zi/zita-convolver/package.nix
+++ b/pkgs/by-name/zi/zita-convolver/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Convolution library by Fons Adriaensen";
-    version = version;
     homepage = "https://kokkinizita.linuxaudio.org/linuxaudio/index.html";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.magnetophon ];
