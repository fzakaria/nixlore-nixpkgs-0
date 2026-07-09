From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fvs2: 0.2.0 -> 0.3.0
Date: Thu, 09 Jul 2026 16:11:28 +0000
Message-ID: <540043.patch.579c5a5649a7@nixpkgs.nixlore.dev>
In-Reply-To: <540043@nixpkgs.nixlore.dev>
References: <540043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540043/commits/579c5a5649a7ec549479bc5d0109fcc1fc69f85a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvs2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fv/fvs2/package.nix b/pkgs/by-name/fv/fvs2/package.nix
index ff4fb1a1e201..8767a9b57cb3 100644
--- a/pkgs/by-name/fv/fvs2/package.nix
+++ b/pkgs/by-name/fv/fvs2/package.nix
@@ -13,16 +13,16 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "fvs2";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "fvs-lab";
     repo = "fvs2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wod+GzJ/tCl0dlAv0PM9I1TG9l96SujrOkSlEsgXp5U=";
+    hash = "sha256-ngKyuDYj/HO//uNA/U5VNemoF4XcpEMS6uHsGmli7DU=";
   };
 
-  vendorHash = "sha256-MDizWAeXJW0YTMrGEtk3Ulvx0InW0EgytrtE9O7T3Ps=";
+  vendorHash = "sha256-+B0wYZnaPbtQUVvcOsth2IIXsj4SgZ0NPqL/GabphzA=";
 
   preBuild = ''
     cp -r ${core} ../core
