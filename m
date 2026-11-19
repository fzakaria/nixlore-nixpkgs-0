From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adif-multitool: 0.1.22 -> 0.1.23
Date: Thu, 19 Nov 2026 00:09:31 +0000
Message-ID: <590171.patch.310352b12fa6@nixpkgs.nixlore.dev>
In-Reply-To: <590171@nixpkgs.nixlore.dev>
References: <590171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590171/commits/310352b12fa65441256fa8ebc206ea4d03c0fc75
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adif-multitool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index 67e9f9ef4282..99a9308b1dfe 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "adif-multitool";
-  version = "0.1.22";
+  version = "0.1.23";
 
   vendorHash = "sha256-Fin0DUvpNPqKXpbDVekvWZYghJIpMLY9IRr2wdbZczc=";
 
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
     owner = "flwyd";
     repo = "adif-multitool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UYnm4S4DP0c2ZkPkPScUHXdKiAz6JY9Lzdu4mAO49Dc=";
+    hash = "sha256-1ybbiwej3A1INtxkziaavPRXOIy/oLskU8z9XdoOZe8=";
   };
 
   meta = {
