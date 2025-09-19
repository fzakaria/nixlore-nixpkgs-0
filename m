From: "royce-c" <114127058+royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firezone: fix AmbientCapabilities systemd unit option typo
Date: Fri, 19 Sep 2025 08:05:34 +0000
Message-ID: <444259.patch.1a81c3b3a0ce@nixpkgs.nixlore.dev>
In-Reply-To: <444259@nixpkgs.nixlore.dev>
References: <444259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444259/commits/1a81c3b3a0ce5c5514b51f0450fd0d7e2c0be986
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/firezone/server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/firezone/server.nix b/nixos/modules/services/networking/firezone/server.nix
index 3206d1d30e76..b83b8b5da94c 100644
--- a/nixos/modules/services/networking/firezone/server.nix
+++ b/nixos/modules/services/networking/firezone/server.nix
@@ -143,7 +143,7 @@ let
     };
 
   commonServiceConfig = {
-    AmbientCapablities = [ ];
+    AmbientCapabilities = [ ];
     CapabilityBoundingSet = [ ];
     LockPersonality = true;
     MemoryDenyWriteExecute = true;
