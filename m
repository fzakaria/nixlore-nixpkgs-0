From: "Tristan Partin" <tristan@partin.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mjmap: 1.0.1 -> 1.1.1
Date: Tue, 04 Aug 2026 21:32:31 +0000
Message-ID: <549306.patch.33e46e36c7ff@nixpkgs.nixlore.dev>
In-Reply-To: <549306@nixpkgs.nixlore.dev>
References: <549306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549306/commits/33e46e36c7ff80df371c1ed7eeb95064de891e89
X-GitHub-Login: tristan957
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Tristan Partin <tristan@partin.io>
---
 pkgs/by-name/mj/mjmap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
index 38009dc629be..d39299571e85 100644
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
