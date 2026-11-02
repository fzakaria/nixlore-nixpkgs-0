From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.53.1 -> 1.53.2
Date: Mon, 02 Nov 2026 06:49:11 +0000
Message-ID: <582108.patch.8acece0d64e9@nixpkgs.nixlore.dev>
In-Reply-To: <582108@nixpkgs.nixlore.dev>
References: <582108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582108/commits/8acece0d64e9d63f3da71820d821f5b39c79b2ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index b83fed5daadd..7573000f451b 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.53.1";
+  version = "1.53.2";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-oPjZTbqr3oA9s0wJFEmcOqYykYxf8/02WyA/W134JSU=";
-      aarch64-darwin = "sha256-Aqvu1XiCMtBHPnfUmBLKUwwhrEg5KLjlChyK0wkEShs=";
+      x86_64-linux = "sha256-uy1akUXl773hyWRQdVpTz6a/w40zIwQ5cotkSa0JZ/U=";
+      aarch64-darwin = "sha256-PYiojAvEGbOo3+gtx2uq5s3VNyRTmE+pQJPVgkZU/eQ=";
     };
   };
 
