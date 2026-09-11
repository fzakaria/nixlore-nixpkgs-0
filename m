From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sway: add sotormd as maintainer
Date: Fri, 11 Sep 2026 03:20:08 +0000
Message-ID: <562108.patch.ed56cd07e40b@nixpkgs.nixlore.dev>
In-Reply-To: <562108@nixpkgs.nixlore.dev>
References: <562108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562108/commits/ed56cd07e40b84d6d0b5de74ee7988bc7c92429a
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/sway.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
index 14f695e1deab..6284162f2a3d 100644
--- a/nixos/modules/programs/wayland/sway.nix
+++ b/nixos/modules/programs/wayland/sway.nix
@@ -204,5 +204,5 @@ in
     ]
   );
 
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ sotormd ];
 }
