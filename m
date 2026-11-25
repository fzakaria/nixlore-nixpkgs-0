From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.53.2 -> 1.53.3
Date: Wed, 25 Nov 2026 18:31:38 +0000
Message-ID: <593215.patch.bb91cb99f6df@nixpkgs.nixlore.dev>
In-Reply-To: <593215@nixpkgs.nixlore.dev>
References: <593215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593215/commits/bb91cb99f6dfbe7679532831a8ae29858aa00c74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 7573000f451b..83686d5cfe0b 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.53.2";
+  version = "1.53.3";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-uy1akUXl773hyWRQdVpTz6a/w40zIwQ5cotkSa0JZ/U=";
-      aarch64-darwin = "sha256-PYiojAvEGbOo3+gtx2uq5s3VNyRTmE+pQJPVgkZU/eQ=";
+      x86_64-linux = "sha256-ABzsZr/ftwju8mRUJ4btDu/BPlGzYnC5PMXnH5h7o/4=";
+      aarch64-darwin = "sha256-FPQztd2J/dpTZY6qr3/pb3pmXKBpUgQtYgMapsZiG8A=";
     };
   };
 
