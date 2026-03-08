From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/budgie: Add eglinfo
Date: Sun, 08 Mar 2026 06:05:32 +0000
Message-ID: <497820.patch.0477e31ea0ed@nixpkgs.nixlore.dev>
In-Reply-To: <497820@nixpkgs.nixlore.dev>
References: <497820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497820/commits/0477e31ea0edff50c9ef55269a37e97ec9142c41
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/docs/commit/892794b23485f692939e930f902ecadbe15ba8c0
---
 nixos/modules/services/desktop-managers/budgie.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/budgie.nix b/nixos/modules/services/desktop-managers/budgie.nix
index 160ac04ecd6d..4816b1312b74 100644
--- a/nixos/modules/services/desktop-managers/budgie.nix
+++ b/nixos/modules/services/desktop-managers/budgie.nix
@@ -199,6 +199,7 @@ in
         gammastep
         grim
         killall
+        mesa-demos # eglinfo
         slurp
         swaybg
         swayidle
