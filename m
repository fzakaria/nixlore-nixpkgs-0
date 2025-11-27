From: "zeus" <zeus1999@vip.qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/frp: format
Date: Thu, 27 Nov 2025 16:12:31 +0000
Message-ID: <465661.patch.79e17b64a813@nixpkgs.nixlore.dev>
In-Reply-To: <465661@nixpkgs.nixlore.dev>
References: <465661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465661/commits/79e17b64a8138a33baaf579e1302b4fff7c05f3f
X-GitHub-Login: zeus-x99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/frp.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index 240345c6ca13..6dad539a201a 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -1,8 +1,7 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
+{ config
+, lib
+, pkgs
+, ...
 }:
 let
   cfg = config.services.frp;
