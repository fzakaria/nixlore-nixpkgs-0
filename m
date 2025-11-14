From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/bluesky-pds: increase PDS_BLOB_UPLOAD_LIMIT
Date: Fri, 14 Nov 2025 23:15:31 +0000
Message-ID: <461753.patch.bb26cfa2942f@nixpkgs.nixlore.dev>
In-Reply-To: <461753@nixpkgs.nixlore.dev>
References: <461753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461753/commits/bb26cfa2942fbea8c6e2328e34a6e0909f68f4a7
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copying upstream
https://github.com/bluesky-social/pds/commit/cdc46aae58ce04a2e64dc6487152d026f4b7b92f
---
 nixos/modules/services/web-apps/bluesky-pds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/bluesky-pds.nix b/nixos/modules/services/web-apps/bluesky-pds.nix
index 56611917f0c8..c19a791a16b1 100644
--- a/nixos/modules/services/web-apps/bluesky-pds.nix
+++ b/nixos/modules/services/web-apps/bluesky-pds.nix
@@ -73,7 +73,7 @@ in
 
           PDS_BLOB_UPLOAD_LIMIT = mkOption {
             type = types.str;
-            default = "52428800";
+            default = "104857600";
             description = "Size limit of uploaded blobs in bytes";
           };
 
