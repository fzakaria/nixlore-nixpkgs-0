From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.53.3 -> 1.53.4
Date: Sat, 05 Dec 2026 16:57:43 +0000
Message-ID: <598023.patch.e93b18957726@nixpkgs.nixlore.dev>
In-Reply-To: <598023@nixpkgs.nixlore.dev>
References: <598023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598023/commits/e93b18957726fa8f6407996af2f266f9a2df8086
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 83686d5cfe0b..84cf1f955b98 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.53.3";
+  version = "1.53.4";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-ABzsZr/ftwju8mRUJ4btDu/BPlGzYnC5PMXnH5h7o/4=";
-      aarch64-darwin = "sha256-FPQztd2J/dpTZY6qr3/pb3pmXKBpUgQtYgMapsZiG8A=";
+      x86_64-linux = "sha256-33jfWjCsN1EodwNrG/J6ny5L9Y3qTxFzBOmuS+YFVS4=";
+      aarch64-darwin = "sha256-WeggpBXEPPj/euA4sqP9O0AbDawF4U3QrLCJGjDIBdg=";
     };
   };
 
