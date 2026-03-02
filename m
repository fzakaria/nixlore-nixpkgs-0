From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/ly: add zacharyarnaise as maintainer
Date: Mon, 02 Mar 2026 00:38:26 +0000
Message-ID: <495666.patch.9062b313cd38@nixpkgs.nixlore.dev>
In-Reply-To: <495666@nixpkgs.nixlore.dev>
References: <495666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495666/commits/9062b313cd385a01070a089fc4afad3fea05818c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71537445b0f337a942171b8e0723d30d6fcc1bd2)
---
 nixos/modules/services/display-managers/ly.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index d9505c440a43..461cffd5d371 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -140,5 +140,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ vonfry ];
+  meta.maintainers = with lib.maintainers; [
+    vonfry
+    zacharyarnaise
+  ];
 }
