From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/lemurs: add support for oo7
Date: Wed, 22 Jul 2026 00:00:12 +0000
Message-ID: <544377.patch.34b87c8c63a9@nixpkgs.nixlore.dev>
In-Reply-To: <544377@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377/commits/34b87c8c63a969de3b6fb3490352cd501d38224f
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/lemurs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index 9b1bc620d694..1de0032ced24 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -62,6 +62,7 @@ in
       # See https://github.com/coastalwhite/lemurs/issues/166
       setLoginUid = false;
       enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
+      oo7.enable = lib.mkDefault config.services.oo7.enable;
     };
 
     environment.systemPackages = [ cfg.package ];
