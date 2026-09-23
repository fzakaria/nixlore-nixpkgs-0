From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/tests/warpgate: fix typo
Date: Wed, 23 Sep 2026 15:15:00 +0000
Message-ID: <566232.patch.2465ae6067bd@nixpkgs.nixlore.dev>
In-Reply-To: <566232@nixpkgs.nixlore.dev>
References: <566232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566232/commits/2465ae6067bd3ac86a3a8229859c632d09909a6c
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8112eeda652937b42901d64b49f6392e1efaa83)
---
 nixos/tests/warpgate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/warpgate.nix b/nixos/tests/warpgate.nix
index 4da769272bb6..d8e2c8e70c1c 100644
--- a/nixos/tests/warpgate.nix
+++ b/nixos/tests/warpgate.nix
@@ -9,7 +9,7 @@
     };
 
     machine2 = {
-      environment.etc."warpgate-db-url".text = "database: sqlite:/var/lib/warpgate/db/";
+      environment.etc."warpgate-db-url".text = "database_url: sqlite:/var/lib/warpgate/db/";
       services.warpgate = {
         enable = true;
         databaseUrlFile = "/etc/warpgate-db-url";
