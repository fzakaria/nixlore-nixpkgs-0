From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud.apps.memories: Change maintainer to RaHoni
Date: Tue, 17 Nov 2026 11:30:27 +0000
Message-ID: <589471.patch.c41a6f4e57f0@nixpkgs.nixlore.dev>
In-Reply-To: <589471@nixpkgs.nixlore.dev>
References: <589471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589471/commits/c41a6f4e57f07917ca65b2076867e4a4230dff0b
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/memories.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
index 7e7b3c3bee34..08a9a374e398 100644
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -35,7 +35,7 @@ let
     homepage = "https://apps.nextcloud.com/apps/memories";
     changelog = "https://github.com/pulsejet/memories/blob/v${currentVersionInfo.version}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    maintainers = with lib.maintainers; [ rahoni ];
   };
 
   go-vod = buildGo127Module rec {
