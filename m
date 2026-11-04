From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/scx-loader: add pkgs.scx.full.meta.maintainers as maintainers
Date: Wed, 04 Nov 2026 00:36:24 +0000
Message-ID: <582932.patch.9df0c376483e@nixpkgs.nixlore.dev>
In-Reply-To: <582932@nixpkgs.nixlore.dev>
References: <582932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582932/commits/9df0c376483e0863faa77927847d61865e94e7dc
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/scx-loader.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
index 2aaa6e574c47..52b7bfef1a84 100644
--- a/nixos/modules/services/scheduling/scx-loader.nix
+++ b/nixos/modules/services/scheduling/scx-loader.nix
@@ -87,5 +87,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ ccicnce113424 ];
+  meta.maintainers = with lib.maintainers; [ ccicnce113424 ] ++ pkgs.scx.full.meta.maintainers;
 }
