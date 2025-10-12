From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloudPackages.apps.hmr_enabler: fix license
Date: Sun, 12 Oct 2025 16:36:32 +0000
Message-ID: <451392.patch.61caa77888f1@nixpkgs.nixlore.dev>
In-Reply-To: <451392@nixpkgs.nixlore.dev>
References: <451392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451392/commits/61caa77888f174fc825c202f54d8d4c21d6f7e9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/nextcloud/hmr_enabler/blob/3d15cd539405d0419cf6dfd9840c2b77a912b285/composer.json#L5

(cherry picked from commit b5af2d701d27acd41cb1d17c49c1812a867742d9)
---
 pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
index 99a88fe25315..d4b645e87934 100644
--- a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
+++ b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
@@ -31,7 +31,7 @@ php.buildComposerProject2 (finalAttrs: {
     description = " Development Nextcloud app to enable apps to use hot module reloading";
     homepage = "https://github.com/nextcloud/hmr_enabler";
     changelog = "https://github.com/nextcloud/hmr_enabler/blob/master/CHANGELOG.md";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ onny ];
   };
 
