From: "greyxp1" <greyxp999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/vellum: add greyxp1 as maintainer
Date: Sat, 22 Aug 2026 15:31:01 +0000
Message-ID: <555427.patch.797b97f5a1a8@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/797b97f5a1a8ff537529eaec93cc79c68b554345
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/vellum.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
index 319318fb9e9f..8d3d5dcb4358 100644
--- a/nixos/modules/services/wayland/vellum.nix
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -71,6 +71,9 @@ in
   };
 
   meta = {
-    maintainers = with lib.maintainers; [ poz ];
+    maintainers = with lib.maintainers; [
+      greyxp1
+      poz
+    ];
   };
 }
