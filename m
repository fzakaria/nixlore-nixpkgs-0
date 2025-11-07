From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] dbip-country-lite: add Guanran928 to maintainers
Date: Fri, 07 Nov 2025 21:47:24 +0000
Message-ID: <459581.patch.0ea890a0b665@nixpkgs.nixlore.dev>
In-Reply-To: <459581@nixpkgs.nixlore.dev>
References: <459581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459581/commits/0ea890a0b6655bdb5b03e7d22683349691fc1924
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91cb66d6984ca6566fd6482ae4fb2dcfa42b7be2)
---
 pkgs/by-name/db/dbip-country-lite/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/db/dbip-country-lite/package.nix b/pkgs/by-name/db/dbip-country-lite/package.nix
index a615a6c4034b..950d820c0a8e 100644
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
