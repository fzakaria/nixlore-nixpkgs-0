From: "Kiran Ostrolenk" <kiran@ostrolenk.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karakeep: fix broken docs link
Date: Tue, 10 Feb 2026 15:27:26 +0000
Message-ID: <489122.patch.8f8a8e1cfc4b@nixpkgs.nixlore.dev>
In-Reply-To: <489122@nixpkgs.nixlore.dev>
References: <489122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489122/commits/8f8a8e1cfc4b70fb75d1da5a4364d2c55140e57e
X-GitHub-Login: CardboardTurkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kiran Ostrolenk <kiran@ostrolenk.co.uk>
---
 nixos/modules/services/web-apps/karakeep.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 7867381007ac..b729e6ba74f9 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -34,7 +34,7 @@ in
           Environment variables to pass to Karakaeep. This is how most settings
           can be configured. Changing DATA_DIR is possible but not supported.
 
-          See <https://docs.karakeep.app/configuration/>
+          See <https://docs.karakeep.app/configuration/environment-variables>
         '';
         type = lib.types.attrsOf lib.types.str;
         default = { };
