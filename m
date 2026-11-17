From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xgboost: add `_81reap` as maintainer
Date: Tue, 17 Nov 2026 23:11:11 +0000
Message-ID: <589675.patch.d0e0fbc24260@nixpkgs.nixlore.dev>
In-Reply-To: <589675@nixpkgs.nixlore.dev>
References: <589675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589675/commits/d0e0fbc24260824b63563564a4c2c090411bd329
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 7be79d86c0ae..f970bdd9e72c 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -246,6 +246,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "xgboost" ];
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
+      _81reap
       nviets
     ];
   };
