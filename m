From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] gimp2: use https for sources
Date: Wed, 04 Mar 2026 13:15:13 +0000
Message-ID: <496560.patch.e0ce1646c6e2@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/e0ce1646c6e2edab34434f7ce552f3c51e536df5
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/applications/graphics/gimp/2.0/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gimp/2.0/default.nix b/pkgs/applications/graphics/gimp/2.0/default.nix
index 23d9c0c93b45..9dd68e31322e 100644
--- a/pkgs/applications/graphics/gimp/2.0/default.nix
+++ b/pkgs/applications/graphics/gimp/2.0/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "http://download.gimp.org/pub/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.bz2";
+    url = "https://download.gimp.org/pub/gimp/v${lib.versions.majorMinor finalAttrs.version}/gimp-${finalAttrs.version}.tar.bz2";
     sha256 = "sha256-UKhF7sEciDH+hmFweVD1uERuNfMO37ms+Y+FwRM/hW4=";
   };
 
