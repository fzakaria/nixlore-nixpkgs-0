From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] curie: update github username NerdyPepper -> oppiliappan
Date: Sun, 31 Aug 2025 14:29:06 +0000
Message-ID: <438928.patch.6f25cca39bd9@nixpkgs.nixlore.dev>
In-Reply-To: <438928@nixpkgs.nixlore.dev>
References: <438928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438928/commits/6f25cca39bd99dceafc6605eb02f6b3c4e71ba01
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/curie/package.nix b/pkgs/by-name/cu/curie/package.nix
index 63d14ddfc34e..bd78c16f1ad0 100644
--- a/pkgs/by-name/cu/curie/package.nix
+++ b/pkgs/by-name/cu/curie/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.0";
 
   src = fetchurl {
-    url = "https://github.com/NerdyPepper/curie/releases/download/v${version}/curie-v${version}.tar.gz";
+    url = "https://github.com/oppiliappan/curie/releases/download/v${version}/curie-v${version}.tar.gz";
     hash = "sha256-B89GNbOmm3lY/cRWQJEFu/5morCM/WrRQb/m6covbt8=";
   };
 
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "Upscaled version of scientifica";
-    homepage = "https://github.com/NerdyPepper/curie";
+    homepage = "https://github.com/oppiliappan/curie";
     license = licenses.ofl;
     platforms = platforms.all;
     maintainers = with maintainers; [ moni ];
