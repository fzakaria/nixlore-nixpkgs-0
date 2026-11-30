From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p2pool: Fix typo in systemd service unit
Date: Mon, 30 Nov 2026 22:19:59 +0000
Message-ID: <595820.patch.fd46e83a6f5d@nixpkgs.nixlore.dev>
In-Reply-To: <595820@nixpkgs.nixlore.dev>
References: <595820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595820/commits/fd46e83a6f5dd1fc91ef5ab32b80da8b88193536
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TimeoutStop => TimeoutStopSec
---
 nixos/modules/services/networking/p2pool.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
index 15bcbe22b17d..8d61e956c45e 100644
--- a/nixos/modules/services/networking/p2pool.nix
+++ b/nixos/modules/services/networking/p2pool.nix
@@ -200,7 +200,7 @@ in
         Group = "p2pool";
         Restart = "always";
         WorkingDirectory = cfg.dataDir;
-        TimeoutStop = 60;
+        TimeoutStopSec = 60;
 
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
 
