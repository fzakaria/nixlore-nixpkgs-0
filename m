From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aqua: 2.62.2 -> 2.66.1
Date: Tue, 17 Nov 2026 11:40:15 +0000
Message-ID: <589477.patch.4ed39f4b07e3@nixpkgs.nixlore.dev>
In-Reply-To: <589477@nixpkgs.nixlore.dev>
References: <589477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589477/commits/4ed39f4b07e33ba175648415ca31dedcfeed6463
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
index 6b9e3ece9408..81efc401b06f 100644
--- a/pkgs/by-name/aq/aqua/package.nix
+++ b/pkgs/by-name/aq/aqua/package.nix
@@ -13,7 +13,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "aqua";
-  version = "2.62.2";
+  version = "2.66.1";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ buildGoModule (finalAttrs: {
     owner = "aquaproj";
     repo = "aqua";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kwa7u4UvJ4yq0MKQUz/hF+I4GLZhX+Kzx3PMivfdOpI=";
+    hash = "sha256-IrJb2TIKgcSffQ4IKmivDEeG2+YJkQN6B1j7+EEKaDk=";
   };
 
-  vendorHash = "sha256-4m0v1zLgtHq2kMg6Y/a0EytY+jE17A2qbbR1gZ4qTBs=";
+  vendorHash = "sha256-xgFQ2iVUbSRupTdCOBe258D5t7kXVP0xEwkuvm+HRgY=";
 
   subPackages = [ "cmd/aqua" ];
 
