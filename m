From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] scientifica: update github username NerdyPepper -> oppiliappan
Date: Sun, 31 Aug 2025 14:29:09 +0000
Message-ID: <438928.patch.069ccf690512@nixpkgs.nixlore.dev>
In-Reply-To: <438928@nixpkgs.nixlore.dev>
References: <438928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438928/commits/069ccf6905125d8e0dcc02e9ae67c62a80cee1e7
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scientifica/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scientifica/package.nix b/pkgs/by-name/sc/scientifica/package.nix
index fcd996cf3681..5f09ddb0eefd 100644
--- a/pkgs/by-name/sc/scientifica/package.nix
+++ b/pkgs/by-name/sc/scientifica/package.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
   version = "2.3";
 
   src = fetchurl {
-    url = "https://github.com/NerdyPepper/scientifica/releases/download/v${version}/scientifica.tar";
+    url = "https://github.com/oppiliappan/scientifica/releases/download/v${version}/scientifica.tar";
     hash = "sha256-8IV4aaDoRsbxddy4U90fEZ6henUhjmO38HNtWo4ein8=";
   };
 
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "Tall and condensed bitmap font for geeks";
-    homepage = "https://github.com/NerdyPepper/scientifica";
+    homepage = "https://github.com/oppiliappan/scientifica";
     license = licenses.ofl;
     platforms = platforms.all;
     maintainers = with maintainers; [ moni ];
