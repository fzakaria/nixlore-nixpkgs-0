From: "koraynilay" <koray.fra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bees: add missing verbosity level 8
Date: Sat, 08 Nov 2025 20:21:42 +0000
Message-ID: <459862.patch.9e2a988b667e@nixpkgs.nixlore.dev>
In-Reply-To: <459862@nixpkgs.nixlore.dev>
References: <459862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459862/commits/9e2a988b667e038ad005284dc4c56d16c828e585
X-GitHub-Login: koraynilay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bees.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
index 1bf794988aa5..a5099db3e2ad 100644
--- a/nixos/modules/services/misc/bees.nix
+++ b/nixos/modules/services/misc/bees.nix
@@ -17,6 +17,7 @@ let
     notice = 5;
     info = 6;
     debug = 7;
+    trace = 8;
   };
 
   fsOptions = with lib.types; {
