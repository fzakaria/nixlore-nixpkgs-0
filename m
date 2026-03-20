From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnunet: 0.26.2 -> 0.29.0
Date: Fri, 20 Mar 2026 00:47:31 +0000
Message-ID: <501483.patch.60c55c31f912@nixpkgs.nixlore.dev>
In-Reply-To: <501483@nixpkgs.nixlore.dev>
References: <501483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501483/commits/60c55c31f91216dc1b493e553595729c60e54698
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnunet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnunet/package.nix b/pkgs/by-name/gn/gnunet/package.nix
index 68efcc0bfeb5..3d59b7b64547 100644
--- a/pkgs/by-name/gn/gnunet/package.nix
+++ b/pkgs/by-name/gn/gnunet/package.nix
@@ -39,11 +39,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnunet";
-  version = "0.26.2";
+  version = "0.29.0";
 
   src = fetchurl {
     url = "mirror://gnu/gnunet/gnunet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-d7fjcM2EA39XktgSU2vFoQNUCeajSqBo0Iyegb6Ak4k=";
+    hash = "sha256-wnBVFl00c4jdSHoH19ExUGyuLuyl7i1Jz8zK2hrCmsw=";
   };
 
   enableParallelBuilding = true;
