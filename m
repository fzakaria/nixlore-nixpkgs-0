From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/90] nixos/rutorrent: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:46 +0000
Message-ID: <450933.patch.a83d736e954c@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/a83d736e954c51533b663cbeedbd08ba73d4e514
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index d1c3c2eafe38..7037eeccf845 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -40,7 +40,7 @@ in
       };
 
       dataDir = mkOption {
-        type = types.str;
+        type = types.path;
         default = "/var/lib/rutorrent";
         description = "Storage path of ruTorrent.";
       };
