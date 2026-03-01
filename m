From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] fix: typo Tommorow -> Tomorrow in dconf.nix
Date: Sun, 01 Mar 2026 13:35:19 +0000
Message-ID: <495519.patch.32b9c23ad182@nixpkgs.nixlore.dev>
In-Reply-To: <495519@nixpkgs.nixlore.dev>
References: <495519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495519/commits/32b9c23ad18226a86970529c534f936e832b79ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b45841285b06a460df7e5badceda8de8b1a077b9)
---
 nixos/modules/programs/dconf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index 767a0bf9632f..42ec0571ef59 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -127,7 +127,7 @@ let
             {
               "com/raggesilver/BlackBox" = {
                 scrollback-lines = mkUint32 10000;
-                theme-dark = "Tommorow Night";
+                theme-dark = "Tomorrow Night";
               };
             }
           '';
