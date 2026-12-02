From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dbip-city-lite: 2026-11 -> 2026-12
Date: Wed, 02 Dec 2026 00:49:55 +0000
Message-ID: <596362.patch.80e36d105866@nixpkgs.nixlore.dev>
In-Reply-To: <596362@nixpkgs.nixlore.dev>
References: <596362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596362/commits/80e36d1058664fa60aad0073fd7df0f0fbb806a5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-city-lite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/db/dbip-city-lite/package.nix b/pkgs/by-name/db/dbip-city-lite/package.nix
index ee27ca9ea12a..4f1c46b4eaf7 100644
--- a/pkgs/by-name/db/dbip-city-lite/package.nix
+++ b/pkgs/by-name/db/dbip-city-lite/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbip-city-lite";
-  version = "2026-11";
+  version = "2026-12";
 
   src = fetchurl {
     url = "https://download.db-ip.com/free/dbip-city-lite-${finalAttrs.version}.mmdb.gz";
-    hash = "sha256-tpxiVRX2NqySEStx3ya7kqV0j2SMebrRJOzZuhyXv0o=";
+    hash = "sha256-nQSZSv9SlaJkhQEt6e94UQti0oVfI7dw9pNCNa/BKuQ=";
   };
 
   dontUnpack = true;
