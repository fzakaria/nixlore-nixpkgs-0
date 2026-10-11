From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geos: enable structuredAttrs
Date: Sun, 11 Oct 2026 20:39:41 +0000
Message-ID: <572954.patch.aafce8bc2cad@nixpkgs.nixlore.dev>
In-Reply-To: <572954@nixpkgs.nixlore.dev>
References: <572954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572954/commits/aafce8bc2cad84b531aefa27404be8c9e66ae088
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geos/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix
index 06b61f943487..7abde2aca165 100644
--- a/pkgs/by-name/ge/geos/package.nix
+++ b/pkgs/by-name/ge/geos/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
     geos = callPackage ./tests.nix { geos = finalAttrs.finalPackage; };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "C/C++ library for computational geometry with a focus on algorithms used in geographic information systems (GIS) software";
     homepage = "https://libgeos.org";
