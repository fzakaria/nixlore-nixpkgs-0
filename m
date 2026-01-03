From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/46] seaborn-data: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:47:08 +0000
Message-ID: <476658.patch.112b5764c5cd@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/112b5764c5cd1e3bb59068c1a3967942970ae66d
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/seaborn-data/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/seaborn-data/default.nix b/pkgs/tools/misc/seaborn-data/default.nix
index f105756072f1..d08303bf6f23 100644
--- a/pkgs/tools/misc/seaborn-data/default.nix
+++ b/pkgs/tools/misc/seaborn-data/default.nix
@@ -13,7 +13,7 @@ let
       description = "Data repository for seaborn examples";
       homepage = "https://github.com/mwaskom/seaborn-data";
       platforms = lib.platforms.all;
-      maintainers = with lib.maintainers; [ mbalatsko ];
+      maintainers = [ ];
     };
   };
   makeSeabornDataPackage =
