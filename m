From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sublime: remove dead url
Date: Sat, 02 Aug 2025 20:21:33 +0000
Message-ID: <430463.patch.77ce1eabbcee@nixpkgs.nixlore.dev>
In-Reply-To: <430463@nixpkgs.nixlore.dev>
References: <430463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430463/commits/77ce1eabbceece271d184875e3b69d93e2534c6b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublime/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/su/sublime/package.nix b/pkgs/by-name/su/sublime/package.nix
index 3f8137f7a783..11e3cd0b59c8 100644
--- a/pkgs/by-name/su/sublime/package.nix
+++ b/pkgs/by-name/su/sublime/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
       fetchurl {
         name = "sublimetext-${version}.tar.bz2";
         urls = [
-          "http://c758482.r82.cf2.rackcdn.com/Sublime%20Text%20${version}.tar.bz2"
           "https://download.sublimetext.com/Sublime%20Text%20${version}.tar.bz2"
         ];
         sha256 = "026g5mppk28lzzzn9ibykcqkrd5msfmg0sc0z8w8jd7v3h28wcq7";
