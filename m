From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/90] nixos/openafs: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:53 +0000
Message-ID: <450933.patch.26f167299145@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/26f16729914510da0b470c311ca8bb6b4e5ab3c8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/openafs/client.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
index 15c59e8db81f..84bd3b865e9b 100644
--- a/nixos/modules/services/network-filesystems/openafs/client.nix
+++ b/nixos/modules/services/network-filesystems/openafs/client.nix
@@ -109,7 +109,7 @@ in
 
         directory = mkOption {
           default = "/var/cache/openafs";
-          type = types.str;
+          type = types.path;
           description = "Cache directory.";
         };
 
@@ -162,7 +162,7 @@ in
 
       mountPoint = mkOption {
         default = "/afs";
-        type = types.str;
+        type = types.path;
         description = ''
           Mountpoint of the AFS file tree, conventionally
           `/afs`. When set to a different value, only
