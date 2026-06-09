From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rmfakecloud: add martinetd as maintainer
Date: Tue, 09 Jun 2026 13:22:22 +0000
Message-ID: <529935.patch.7a399fd56d95@nixpkgs.nixlore.dev>
In-Reply-To: <529935@nixpkgs.nixlore.dev>
References: <529935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529935/commits/7a399fd56d955a483d27001c1625f1ea4a84fecd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: https://github.com/NixOS/nixpkgs/pull/529771#discussion_r3378389488
(cherry picked from commit d1faf06ac27095da913eb7271cf84ab23dfa23a7)
---
 nixos/modules/services/misc/rmfakecloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
index f04fcc35de6b..6cfe5693cc82 100644
--- a/nixos/modules/services/misc/rmfakecloud.nix
+++ b/nixos/modules/services/misc/rmfakecloud.nix
@@ -146,5 +146,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ ];
+  meta.maintainers = with lib.maintainers; [ martinetd ];
 }
