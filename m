From: "Lemon Lam" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/tests/warpgate: fix typo
Date: Fri, 21 Aug 2026 16:00:08 +0000
Message-ID: <555116.patch.e8112eeda652@nixpkgs.nixlore.dev>
In-Reply-To: <555116@nixpkgs.nixlore.dev>
References: <555116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555116/commits/e8112eeda652937b42901d64b49f6392e1efaa83
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/warpgate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/warpgate.nix b/nixos/tests/warpgate.nix
index 64ec9bd6dc22..5a0969398c13 100644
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
