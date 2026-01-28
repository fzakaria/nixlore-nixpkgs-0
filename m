From: "HypnoticOcelot" <57046530+RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-pim: add akonadi-contacts
Date: Wed, 28 Jan 2026 23:35:23 +0000
Message-ID: <484899.patch.2161e61b7d71@nixpkgs.nixlore.dev>
In-Reply-To: <484899@nixpkgs.nixlore.dev>
References: <484899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484899/commits/2161e61b7d71bf4822be6207578df82b4ba88602
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kde-pim.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/kde-pim.nix b/nixos/modules/programs/kde-pim.nix
index f00a316f20ff..022d263471b7 100644
--- a/nixos/modules/programs/kde-pim.nix
+++ b/nixos/modules/programs/kde-pim.nix
@@ -40,6 +40,7 @@ in
         # Only needed when using the Merkuro Contacts widget in Plasma.
         ++ lib.optionals config.services.desktopManager.plasma6.enable [
           kcontacts
+          akonadi-contacts
         ]
       );
   };
