From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dbip-country-lite: 2026-10 -> 2026-11
Date: Thu, 05 Nov 2026 01:29:38 +0000
Message-ID: <583418.patch.0d2d342b7c22@nixpkgs.nixlore.dev>
In-Reply-To: <583418@nixpkgs.nixlore.dev>
References: <583418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583418/commits/0d2d342b7c2228a52660aabc9b0245cccde381c0
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-country-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbip-country-lite/package.nix b/pkgs/by-name/db/dbip-country-lite/package.nix
index 07c581514cef..667b44509e59 100644
--- a/pkgs/by-name/db/dbip-country-lite/package.nix
+++ b/pkgs/by-name/db/dbip-country-lite/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbip-country-lite";
-  version = "2026-10";
+  version = "2026-11";
 
   src = fetchurl {
     url = "https://download.db-ip.com/free/dbip-country-lite-${finalAttrs.version}.mmdb.gz";
-    hash = "sha256-TNRFNt39QP7H7KlKIz99GfONRw5lIuZTy40nAB9f4Xc=";
+    hash = "sha256-df5DABD204qMQzHCAr8N9s4yIabm2CO55abZUeTPl1g=";
   };
 
   dontUnpack = true;
