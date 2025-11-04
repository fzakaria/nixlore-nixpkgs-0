From: "Stefan Tatschner" <stefan@rumpelsepp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] writefreely: Remove faulty backslash in script
Date: Tue, 04 Nov 2025 14:12:26 +0000
Message-ID: <458481.patch.c1c241dffd7a@nixpkgs.nixlore.dev>
In-Reply-To: <458481@nixpkgs.nixlore.dev>
References: <458481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458481/commits/c1c241dffd7a4a6a301b431d72d61feab68f472a
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/writefreely.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/writefreely.nix b/nixos/modules/services/web-apps/writefreely.nix
index b2969ed1bcfa..f1571d0e0d5f 100644
--- a/nixos/modules/services/web-apps/writefreely.nix
+++ b/nixos/modules/services/web-apps/writefreely.nix
@@ -124,7 +124,7 @@ let
           --silent \
           --raw \
           --skip-column-names \
-          --execute "$1" \
+          --execute "$1"
         )
 
         echo $result
