From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stashcat: 6.56.0 -> 6.57.0
Date: Thu, 29 Oct 2026 10:58:28 +0000
Message-ID: <580465.patch.c1031bd02720@nixpkgs.nixlore.dev>
In-Reply-To: <580465@nixpkgs.nixlore.dev>
References: <580465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580465/commits/c1031bd02720251811a2259b1fcebd19ec330257
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stashcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stashcat/package.nix b/pkgs/by-name/st/stashcat/package.nix
index 19c864d37d39..55fa2da9f91b 100644
--- a/pkgs/by-name/st/stashcat/package.nix
+++ b/pkgs/by-name/st/stashcat/package.nix
@@ -24,11 +24,11 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "stashcat";
-  version = "6.56.0";
+  version = "6.57.0";
 
   src = fetchurl {
     url = "http://deb.stashcat.com/repo01/dists/stashcat-dc/main/binary-amd64/stashcat-dc/${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
-    hash = "sha512-qWK7XCWuRpW+vE0b5Ljj1lC3ml8Zqj3cvJVry6HoBzhvdkW3iwVtSBNwo+4+Fl+GWrRuJ0MdeU1GtLM5EeYsVQ==";
+    hash = "sha512-fdGHMOgyTZuLdeEU0xE257puGGjQAz0KWyDYsVlV5H9/X8Tsj4KjJcBwNVXtKyCScIpXfUumYgijREwyrbXCzQ==";
   };
 
   strictDeps = true;
