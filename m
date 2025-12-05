From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] nixos/qt: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:15 +0000
Message-ID: <468214.patch.2714531aa159@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/2714531aa159b3de180777e1ce4d1e52a0ad9841
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 7b2f0f8332f5..b955423085e0 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -211,7 +211,7 @@ in
         }
       ];
 
-    environment.variables = {
+    environment.sessionVariables = {
       QT_QPA_PLATFORMTHEME = lib.mkIf (cfg.platformTheme != null) cfg.platformTheme;
       QT_STYLE_OVERRIDE = lib.mkIf (cfg.style != null) cfg.style;
     };
