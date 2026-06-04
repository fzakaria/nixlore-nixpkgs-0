From: "puttaalu" <ashik@inflo.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] font-smc-anjalioldlipi: fix typo in description
Date: Thu, 04 Jun 2026 20:34:03 +0000
Message-ID: <528119.patch.bea0047f67b7@nixpkgs.nixlore.dev>
In-Reply-To: <528119@nixpkgs.nixlore.dev>
References: <528119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528119/commits/bea0047f67b7e745ea8bbc05074a0cbd9d3cd36a
X-GitHub-Login: aashiks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix b/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
index ec5cc96ebb87..e6af2aba84fe 100644
--- a/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
+++ b/pkgs/by-name/fo/font-smc-anjalioldlipi/package.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "A traditional style Malayalam font, designed by Kevin Siji. Maintaines by SMC";
+    description = "A traditional style Malayalam font, designed by Kevin Siji. Maintained by SMC";
     homepage = "https://smc.org.in/fonts/anjalioldlipi";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
