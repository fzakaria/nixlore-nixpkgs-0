From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/90] nixos/cachefilesd: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:31 +0000
Message-ID: <450933.patch.95030532bd97@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/95030532bd971d26f5f020afe0f6fdebabaadcb5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/cachefilesd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/cachefilesd.nix b/nixos/modules/services/network-filesystems/cachefilesd.nix
index 0c555fd60181..91d7fb10f00c 100644
--- a/nixos/modules/services/network-filesystems/cachefilesd.nix
+++ b/nixos/modules/services/network-filesystems/cachefilesd.nix
@@ -26,7 +26,7 @@ in
       };
 
       cacheDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/cache/fscache";
         description = "Directory to contain filesystem cache.";
       };
