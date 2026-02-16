From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixos/portable: remove unnecessary _file in test
Date: Mon, 16 Feb 2026 21:16:06 +0000
Message-ID: <491160.patch.2d27bddcce28@nixpkgs.nixlore.dev>
In-Reply-To: <491160@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160/commits/2d27bddcce28954f192101f8c76b3403e56f724b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module system's fallback is sufficient for this standalone test.
---
 nixos/modules/system/service/portable/test.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/system/service/portable/test.nix b/nixos/modules/system/service/portable/test.nix
index f1d508805870..acc07742dfcb 100644
--- a/nixos/modules/system/service/portable/test.nix
+++ b/nixos/modules/system/service/portable/test.nix
@@ -22,7 +22,6 @@ let
     };
 
   exampleConfig = {
-    _file = "${__curPos.file}:${toString __curPos.line}";
     services = {
       service1 = {
         process = {
