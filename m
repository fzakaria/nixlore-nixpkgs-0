From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/opensearch: Fix network.host option description
Date: Wed, 23 Sep 2026 18:14:32 +0000
Message-ID: <566282.patch.2914dd05dcc7@nixpkgs.nixlore.dev>
In-Reply-To: <566282@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282/commits/2914dd05dcc78df88e3bd5172606f2d4bd032f80
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/opensearch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
index 46a06b5d2216..a620c38a8660 100644
--- a/nixos/modules/services/search/opensearch.nix
+++ b/nixos/modules/services/search/opensearch.nix
@@ -39,7 +39,7 @@ in
           type = lib.types.str;
           default = "127.0.0.1";
           description = ''
-            Which port this service should listen on.
+            Which address this service should listen on.
           '';
         };
 
