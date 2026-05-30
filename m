From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 11.94.0 -> 11.99.0
Date: Sat, 30 May 2026 08:44:08 +0000
Message-ID: <525881.patch.efb2d3c7b134@nixpkgs.nixlore.dev>
In-Reply-To: <525881@nixpkgs.nixlore.dev>
References: <525881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525881/commits/efb2d3c7b1342e4075f1f94b8e0968f4626f44b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index 7a4d0162dd2f..05c0d5d03986 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "postman";
-  version = "11.94.0";
+  version = "11.99.0";
 
   src =
     let
@@ -27,10 +27,10 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-rZLqbcX5ZRNeDUyEWcsLWMr3KXsnXRKBRmLZKMH9gIs=";
-        aarch64-linux = "sha256-sMJohqgY8DrC7DLgU9AQofLWMhebznAJSLFe5D65c4M=";
-        x86_64-darwin = "sha256-Bit/M3Z+3bJsGSWdCDp9xK9RnxH6bptI0eMqt28dwHQ=";
-        x86_64-linux = "sha256-PsTFM5UwX104G8YIwAy1OY4EgNhspupkPJ53y3qwGUc=";
+        aarch64-darwin = "sha256-ZM8Yx2smF/z7veU269KC/pCvjw29dRRm16iK9d19F20=";
+        aarch64-linux = "sha256-GiGXl6v7LK5FqY/DYNjwZQRrEPyQWQnKXee4FRLjv1U=";
+        x86_64-darwin = "sha256-4HMOB6OrXgjbZ0PzmjYQ13rnzObVRdNH7ELshiYbUtI=";
+        x86_64-linux = "sha256-gt04no9dEzprO2wGueTC0awk28bz1l9b4U4FEc58WqA=";
       };
     };
 
