From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yquake2-ground-zero: 2.07 -> 2.16
Date: Thu, 19 Nov 2026 16:26:04 +0000
Message-ID: <590514.patch.a9d2497199bb@nixpkgs.nixlore.dev>
In-Reply-To: <590514@nixpkgs.nixlore.dev>
References: <590514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590514/commits/a9d2497199bbb08cadee7bdd5701af6ce263a05b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/yq/yquake2/games.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2/games.nix b/pkgs/by-name/yq/yquake2/games.nix
index f8de785a028c..f405c4d6af6b 100644
--- a/pkgs/by-name/yq/yquake2/games.nix
+++ b/pkgs/by-name/yq/yquake2/games.nix
@@ -15,9 +15,9 @@ let
 
     ground-zero = {
       id = "rogue";
-      version = "2.07";
+      version = "2.16";
       description = "'Ground Zero' for Yamagi Quake II";
-      sha256 = "1m2r4vgfdxpsi0lkf32liwf1433mdhhmjxiicjwzqjlkncjyfcb1";
+      sha256 = "sha256-jmqnc/qEzsh+aoM62y8EKQa6dYQ9KE4vxschID50+PA=";
     };
 
     the-reckoning = {
