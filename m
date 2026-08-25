From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjmap: 1.0.1 -> 1.1.1
Date: Tue, 25 Aug 2026 19:56:07 +0000
Message-ID: <556512.patch.e1c0ff6e3ce8@nixpkgs.nixlore.dev>
In-Reply-To: <556512@nixpkgs.nixlore.dev>
References: <556512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556512/commits/e1c0ff6e3ce8cfeeb6958f2fd99d56f528794607
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
index 8bd3d74f477e..9e7f4a285c22 100644
--- a/pkgs/by-name/mj/mjmap/package.nix
+++ b/pkgs/by-name/mj/mjmap/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.0.1";
+  version = "1.1.1";
 in
 
 buildGoModule {
@@ -20,7 +20,7 @@ buildGoModule {
     owner = "~rockorager";
     repo = "mjmap";
     rev = "v${version}";
-    hash = "sha256-VV+bZ01l+uEe3wqdYyVwpzsZJNzoTCD38F6a58dozbg=";
+    hash = "sha256-DUAwarg2yb2f+1O1oV3aXqkzh92CFhkesCY+54LPiFM=";
   };
 
   vendorHash = "sha256-sZsS8q/hkA2T/8QmtKzNof0mzCuWYin227+/7k3XTM0=";
