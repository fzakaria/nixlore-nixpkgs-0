From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/90] nixos/saunafs: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:30 +0000
Message-ID: <450933.patch.556858dcf6c7@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/556858dcf6c739bfe758b5da4ff48792d8aadbaf
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/saunafs.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/saunafs.nix b/nixos/modules/services/network-filesystems/saunafs.nix
index e0c8788a8738..725ee7d4a1e8 100644
--- a/nixos/modules/services/network-filesystems/saunafs.nix
+++ b/nixos/modules/services/network-filesystems/saunafs.nix
@@ -136,7 +136,7 @@ in
             freeformType = settingsFormat.type;
 
             options.DATA_PATH = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/saunafs/master";
               description = "Data storage directory.";
             };
@@ -154,7 +154,7 @@ in
             freeformType = settingsFormat.type;
 
             options.DATA_PATH = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/saunafs/metalogger";
               description = "Data storage directory";
             };
@@ -193,7 +193,7 @@ in
             freeformType = settingsFormat.type;
 
             options.DATA_PATH = lib.mkOption {
-              type = lib.types.str;
+              type = lib.types.path;
               default = "/var/lib/saunafs/chunkserver";
               description = "Directory for chunck meta data";
             };
