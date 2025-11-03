From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dbip-country-lite: add Guanran928 to maintainers
Date: Mon, 03 Nov 2025 13:55:27 +0000
Message-ID: <458102.patch.91cb66d6984c@nixpkgs.nixlore.dev>
In-Reply-To: <458102@nixpkgs.nixlore.dev>
References: <458102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458102/commits/91cb66d6984ca6566fd6482ae4fb2dcfa42b7be2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbip-country-lite/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbip-country-lite/package.nix b/pkgs/by-name/db/dbip-country-lite/package.nix
index 11232a1e7ff7..1c484c2f8224 100644
--- a/pkgs/by-name/db/dbip-country-lite/package.nix
+++ b/pkgs/by-name/db/dbip-country-lite/package.nix
@@ -29,7 +29,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Free IP to Country Lite database by DB-IP";
     homepage = "https://db-ip.com/db/download/ip-to-country-lite";
     license = lib.licenses.cc-by-40;
-    maintainers = with lib.maintainers; [ nickcao ];
+    maintainers = with lib.maintainers; [
+      nickcao
+      Guanran928
+    ];
     platforms = lib.platforms.all;
   };
 })
