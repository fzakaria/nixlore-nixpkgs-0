From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus-exporters: remove unused imports
Date: Fri, 09 Jan 2026 14:32:51 +0000
Message-ID: <478425.patch.a517010c3cfb@nixpkgs.nixlore.dev>
In-Reply-To: <478425@nixpkgs.nixlore.dev>
References: <478425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478425/commits/a517010c3cfb6e6ebfd652b5b3271954cfbd51f7
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove foldl, maintainers, optional, and mkOptionDefault from the
inherit list as they are not used.
---
 nixos/modules/services/monitoring/prometheus/exporters.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 0e38fb27508f..2d11e03d07de 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -10,11 +10,9 @@
 let
   inherit (lib)
     concatStrings
-    foldl
     foldl'
     genAttrs
     literalExpression
-    maintainers
     mapAttrs
     mapAttrsToList
     mkDefault
@@ -22,9 +20,7 @@ let
     mkIf
     mkMerge
     mkOption
-    optional
     types
-    mkOptionDefault
     flip
     attrNames
     xor
