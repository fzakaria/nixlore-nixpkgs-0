From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pgformatter: enable `strictDeps` and `__structuredAttrs`
Date: Sat, 09 May 2026 20:23:23 +0000
Message-ID: <518491.patch.e2d94963a40b@nixpkgs.nixlore.dev>
In-Reply-To: <518491@nixpkgs.nixlore.dev>
References: <518491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518491/commits/e2d94963a40b6c99fe92d1495f61dcacf6015d1e
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index 3833cf85004f..142acea85995 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -17,6 +17,9 @@ perlPackages.buildPerlPackage rec {
     hash = "sha256-OWw47okAs8x4Ri8+IJHPhy6YSkSN2sBlJ0v8h6GlhfU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   outputs = [ "out" ];
 
   makeMakerFlags = [ "INSTALLDIRS=vendor" ];
