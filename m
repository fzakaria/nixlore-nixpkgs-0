From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dbip-country-lite: 2026-11 -> 2026-12
Date: Wed, 02 Dec 2026 00:49:54 +0000
Message-ID: <596362.patch.0cdbb8e2443c@nixpkgs.nixlore.dev>
In-Reply-To: <596362@nixpkgs.nixlore.dev>
References: <596362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596362/commits/0cdbb8e2443cd7387c2be8e685bd0d07465224be
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-country-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbip-country-lite/package.nix b/pkgs/by-name/db/dbip-country-lite/package.nix
index 667b44509e59..96aedac793a7 100644
--- a/pkgs/by-name/db/dbip-country-lite/package.nix
+++ b/pkgs/by-name/db/dbip-country-lite/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbip-country-lite";
-  version = "2026-11";
+  version = "2026-12";
 
   src = fetchurl {
     url = "https://download.db-ip.com/free/dbip-country-lite-${finalAttrs.version}.mmdb.gz";
-    hash = "sha256-df5DABD204qMQzHCAr8N9s4yIabm2CO55abZUeTPl1g=";
+    hash = "sha256-N322vqdimQTqzkv8hCkdG/kAi8BccaGySvL/o3sQxSE=";
   };
 
   dontUnpack = true;
