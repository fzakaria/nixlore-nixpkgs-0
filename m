From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fairywren: add iamanaws as maintainer
Date: Sun, 08 Feb 2026 06:34:39 +0000
Message-ID: <488228.patch.079e39d54fa6@nixpkgs.nixlore.dev>
In-Reply-To: <488228@nixpkgs.nixlore.dev>
References: <488228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488228/commits/079e39d54fa6c5a9d9e36833a13629b1742d041b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fairywren/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 38470a693b1d..090ac2bd533f 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -41,7 +41,7 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
     meta = {
       description = "FairyWren Icon Set";
       homepage = "https://gitlab.com/aiyahm/FairyWren-Icons";
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ iamanaws ];
       platforms = lib.platforms.all;
       license = with lib.licenses; [ gpl3Plus ];
     };
