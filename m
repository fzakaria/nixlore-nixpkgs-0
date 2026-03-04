From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] itsx: use https for sources
Date: Wed, 04 Mar 2026 13:15:30 +0000
Message-ID: <496560.patch.e2f349b6c7f1@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/e2f349b6c7f13fa75b2aab320a1fc2ea70e4709b
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/it/itsx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itsx/package.nix b/pkgs/by-name/it/itsx/package.nix
index a6d51625e7e8..a59ebed5838c 100644
--- a/pkgs/by-name/it/itsx/package.nix
+++ b/pkgs/by-name/it/itsx/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "itsx";
 
   src = fetchurl {
-    url = "http://microbiology.se/sw/ITSx_${finalAttrs.version}.tar.gz";
+    url = "https://microbiology.se/sw/ITSx_${finalAttrs.version}.tar.gz";
     sha256 = "0lrmy2n3ax7f208k0k8l3yz0j5cpz05hv4hx1nnxzn0c51z1pc31";
   };
 
