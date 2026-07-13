From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agent-safehouse: add Br1ght0ne to maintainers
Date: Mon, 13 Jul 2026 02:23:07 +0000
Message-ID: <541287.patch.4cbf1cdc14c5@nixpkgs.nixlore.dev>
In-Reply-To: <541287@nixpkgs.nixlore.dev>
References: <541287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541287/commits/4cbf1cdc14c5ef368c3112541567066357af5868
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-safehouse/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/agent-safehouse/package.nix b/pkgs/by-name/ag/agent-safehouse/package.nix
index 4c3d91b3981d..c07c75768503 100644
--- a/pkgs/by-name/ag/agent-safehouse/package.nix
+++ b/pkgs/by-name/ag/agent-safehouse/package.nix
@@ -47,6 +47,9 @@ stdenvNoCC.mkDerivation rec {
     mainProgram = "safehouse";
     license = lib.licenses.asl20;
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ myzel394 ];
+    maintainers = with lib.maintainers; [
+      myzel394
+      Br1ght0ne
+    ];
   };
 }
