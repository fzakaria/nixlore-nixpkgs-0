From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/93] azuredatastudio: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:11 +0000
Message-ID: <516961.patch.d3a857bf9600@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/d3a857bf9600607b8c87889530614189531de94c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azuredatastudio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 6739d0cac653..9936f1596716 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    name = "${pname}-${version}.tar.gz";
+    name = "azuredatastudio-${version}.tar.gz";
 
     # Url can be found at: https://github.com/microsoft/azuredatastudio/releases
     # In the downloads table for Linux .tar.gz
