From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflex-app: 2.0 -> 2.1
Date: Wed, 25 Nov 2026 21:11:58 +0000
Message-ID: <593283.patch.dbffa9e94d9e@nixpkgs.nixlore.dev>
In-Reply-To: <593283@nixpkgs.nixlore.dev>
References: <593283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593283/commits/dbffa9e94d9ee177994046a68b07ad9dbc403939
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://stuntsoftware.com/reflex/
---
 pkgs/by-name/re/reflex-app/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reflex-app/package.nix b/pkgs/by-name/re/reflex-app/package.nix
index 2a3519f751d0..c64af684f9e8 100644
--- a/pkgs/by-name/re/reflex-app/package.nix
+++ b/pkgs/by-name/re/reflex-app/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "reflex-app";
-  version = "2.0";
+  version = "2.1";
 
   src = fetchurl {
     url = "https://stuntsoftware.com/download/reflex_${finalAttrs.version}.zip";
-    hash = "sha256-2CfNMs9zDFyFgrIAuh37bB3wPjDDrGsyyFY65n0CtIk=";
+    hash = "sha256-wzFkRXjFfjmiuCRMALT9oiWG6NZWQTQqbFZZO3Aoi/w=";
   };
 
   strictDeps = true;
