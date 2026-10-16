From: "Gereon Schomber" <gereon.schomber@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] managarr: 0.7.3 -> 0.8.2
Date: Fri, 16 Oct 2026 20:15:15 +0000
Message-ID: <574965.patch.ac35754f2dab@nixpkgs.nixlore.dev>
In-Reply-To: <574965@nixpkgs.nixlore.dev>
References: <574965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574965/commits/ac35754f2dab26b154612714db7201616e0afdd9
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managarr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
index 77788ad68e26..a80e99f8cff1 100644
--- a/pkgs/by-name/ma/managarr/package.nix
+++ b/pkgs/by-name/ma/managarr/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "managarr";
-  version = "0.7.3";
+  version = "0.8.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Dark-Alex-17";
     repo = "managarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NdKtyvWNFBhXb6bxclfa/68/5WqOhlqLnEd0e2LQ10Q=";
+    hash = "sha256-AZaQXmo61BVsQGqHX5S+34pxEjDbxGMpmGsDewlyWcg=";
   };
 
-  cargoHash = "sha256-yecVTD/UC0vNuCRpLBr7GxT3Bs+Zs5oZHNcBa2HQns4=";
+  cargoHash = "sha256-A0gA56I+3vsGH0i6joXCsZiLjGct9m1F/Wx/pT2Mjws=";
 
   nativeBuildInputs = [ perl ];
 
