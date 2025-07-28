From: =?utf-8?q?Murphy_S=C3=BCnnenwold?= <git@murphy.science>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: add `with pkgs; ` to example plugins
Date: Mon, 28 Jul 2025 10:55:14 +0000
Message-ID: <429056.patch.93077f457291@nixpkgs.nixlore.dev>
In-Reply-To: <429056@nixpkgs.nixlore.dev>
References: <429056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429056/commits/93077f4572910d2d1364d75ecb64b978dda2b1aa
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 35d8f370eae9..13f283472f5e 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -238,7 +238,7 @@ in
           types.listOf networkManagerPluginPackage;
         default = [ ];
         example = literalExpression ''
-          [
+          with pkgs; [
             networkmanager-fortisslvpn
             networkmanager-iodine
             networkmanager-l2tp
