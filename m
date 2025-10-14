From: "c2fc2f" <contact@c2fc2f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/neo4j: add c2fc2f as maintainer
Date: Tue, 14 Oct 2025 13:51:40 +0000
Message-ID: <451958.patch.17234a81c728@nixpkgs.nixlore.dev>
In-Reply-To: <451958@nixpkgs.nixlore.dev>
References: <451958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451958/commits/17234a81c728e55711d8be9064612ab13327c240
X-GitHub-Login: c2fc2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index 333787354228..dcb5221eda68 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -717,6 +717,6 @@ in
     };
 
   meta = {
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.c2fc2f ];
   };
 }
