From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: add support for oo7 as secret provider
Date: Sun, 12 Jul 2026 23:35:28 +0000
Message-ID: <541245.patch.666a9d9b6903@nixpkgs.nixlore.dev>
In-Reply-To: <541245@nixpkgs.nixlore.dev>
References: <541245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541245/commits/666a9d9b690330177810e0414871488178c20fb2
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 7bc23926db36..9ff9a799214f 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -103,6 +103,7 @@ in
         startSession = true;
         unixAuth = true;
         enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
+        oo7.enable = lib.mkDefault config.services.oo7.enable;
       };
     }
     // optionalAttrs dmcfg.autoLogin.enable {
