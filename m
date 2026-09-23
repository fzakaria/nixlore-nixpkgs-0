From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/akkoma: add yuka to maintainers
Date: Wed, 23 Sep 2026 17:14:11 +0000
Message-ID: <566270.patch.869d13d6b513@nixpkgs.nixlore.dev>
In-Reply-To: <566270@nixpkgs.nixlore.dev>
References: <566270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566270/commits/869d13d6b513ca5cd393d38cb476512dae582f97
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/akkoma.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index cec8b819ac96..55cbdb4947c2 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1393,6 +1393,6 @@ in
     };
   };
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ yuka ];
   meta.doc = ./akkoma.md;
 }
