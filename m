From: "zeus" <zeus1999@vip.qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/frp: format
Date: Sun, 30 Nov 2025 10:32:40 +0000
Message-ID: <466527.patch.bdfa501d0651@nixpkgs.nixlore.dev>
In-Reply-To: <466527@nixpkgs.nixlore.dev>
References: <466527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466527/commits/bdfa501d06510bf14c99e64bc3ab2c70debb8c7a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79e17b64a8138a33baaf579e1302b4fff7c05f3f)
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
