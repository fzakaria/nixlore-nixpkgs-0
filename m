From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zeronet: fix meta.maintainers
Date: Wed, 22 Oct 2025 23:37:34 +0000
Message-ID: <454713.patch.8433198def94@nixpkgs.nixlore.dev>
In-Reply-To: <454713@nixpkgs.nixlore.dev>
References: <454713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454713/commits/8433198def9414c7bc09f2bb4476e4e616b04a1d
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 982ede4108972fad3e7f7e77f08039ebeaa78402
---
 nixos/modules/services/networking/zeronet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
index fd85f29e300e..9dc737bd7d0d 100644
--- a/nixos/modules/services/networking/zeronet.nix
+++ b/nixos/modules/services/networking/zeronet.nix
@@ -134,6 +134,6 @@ with lib;
   ];
 
   meta = {
-    inherit (pkgs.zeronet) maintainers;
+    inherit (pkgs.zeronet.meta) maintainers;
   };
 }
