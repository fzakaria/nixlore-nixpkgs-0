From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sratom: 0.6.20 -> 0.6.22
Date: Wed, 25 Feb 2026 14:58:31 +0000
Message-ID: <494060.patch.230fedcb6cb5@nixpkgs.nixlore.dev>
In-Reply-To: <494060@nixpkgs.nixlore.dev>
References: <494060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494060/commits/230fedcb6cb5d1cc037ee04e561b5b61e2178552
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/sratom/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/sratom/package.nix b/pkgs/by-name/sr/sratom/package.nix
index 37e8dbcfff8b..6fee376a7611 100644
--- a/pkgs/by-name/sr/sratom/package.nix
+++ b/pkgs/by-name/sr/sratom/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   src = fetchurl {
-    url = "https://download.drobilla.net/sratom-${version}.tar.xz";
+    url = "https://download.drobilla.net/sratom-${finalAttrs.version}.tar.xz";
     hash = "sha256-Agm30PIslqu0FnIu1zWwkzvkeTHs/0qksm3td2C08lI=";
   };
 
