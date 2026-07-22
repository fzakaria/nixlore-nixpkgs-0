From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postman: 11.94.0 -> 11.99.0
Date: Wed, 22 Jul 2026 18:14:28 +0000
Message-ID: <544630.patch.b612fd12a1ee@nixpkgs.nixlore.dev>
In-Reply-To: <544630@nixpkgs.nixlore.dev>
References: <544630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544630/commits/b612fd12a1ee3eca1ac120f13095fa8a784699ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postman/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/postman/package.nix b/pkgs/by-name/po/postman/package.nix
index f6cc6f17d9d5..de2eb1b5c778 100644
--- a/pkgs/by-name/po/postman/package.nix
+++ b/pkgs/by-name/po/postman/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "postman";
-  version = "11.94.0";
+  version = "11.99.0";
 
   src =
     let
@@ -26,9 +26,9 @@ let
       name = "postman-${version}.${if stdenvNoCC.hostPlatform.isLinux then "tar.gz" else "zip"}";
       url = "https://dl.pstmn.io/download/version/${version}/${system}";
       hash = selectSystem {
-        aarch64-darwin = "sha256-rZLqbcX5ZRNeDUyEWcsLWMr3KXsnXRKBRmLZKMH9gIs=";
-        aarch64-linux = "sha256-sMJohqgY8DrC7DLgU9AQofLWMhebznAJSLFe5D65c4M=";
-        x86_64-linux = "sha256-PsTFM5UwX104G8YIwAy1OY4EgNhspupkPJ53y3qwGUc=";
+        aarch64-darwin = "sha256-ZM8Yx2smF/z7veU269KC/pCvjw29dRRm16iK9d19F20=";
+        aarch64-linux = "sha256-GiGXl6v7LK5FqY/DYNjwZQRrEPyQWQnKXee4FRLjv1U=";
+        x86_64-linux = "sha256-gt04no9dEzprO2wGueTC0awk28bz1l9b4U4FEc58WqA=";
       };
     };
 
