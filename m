From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rmfakecloud: add martinetd as maintainer
Date: Tue, 09 Jun 2026 05:10:20 +0000
Message-ID: <529771.patch.d1faf06ac270@nixpkgs.nixlore.dev>
In-Reply-To: <529771@nixpkgs.nixlore.dev>
References: <529771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529771/commits/d1faf06ac27095da913eb7271cf84ab23dfa23a7
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: https://github.com/NixOS/nixpkgs/pull/529771#discussion_r3378389488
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
