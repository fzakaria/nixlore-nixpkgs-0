From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vkd3d-proton: add myself as maintainer
Date: Tue, 14 Jul 2026 13:21:20 +0000
Message-ID: <541792.patch.87a82838b1dd@nixpkgs.nixlore.dev>
In-Reply-To: <541792@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792/commits/87a82838b1dddbd554f5ef0b377a6dba07609284
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkd3d-proton/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
index 77c5911e6743..ae38888f81f1 100644
--- a/pkgs/by-name/vk/vkd3d-proton/package.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/package.nix
@@ -58,7 +58,7 @@ let
         homepage = "https://github.com/HansKristian-Work/vkd3d-proton";
         description = "Fork of VKD3D, which aims to implement the full Direct3D 12 API on top of Vulkan";
         license = lib.licenses.lgpl21Plus;
-        maintainers = [ ];
+        maintainers = with lib.maintainers; [ borgvall ];
         platforms = if isWindows then lib.platforms.windows else wine.meta.platforms;
       };
     };
