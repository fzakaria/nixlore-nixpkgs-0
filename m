From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloudPackages.apps.hmr_enabler: fix license
Date: Sat, 11 Oct 2025 22:01:43 +0000
Message-ID: <451148.patch.b5af2d701d27@nixpkgs.nixlore.dev>
In-Reply-To: <451148@nixpkgs.nixlore.dev>
References: <451148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451148/commits/b5af2d701d27acd41cb1d17c49c1812a867742d9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/nextcloud/hmr_enabler/blob/3d15cd539405d0419cf6dfd9840c2b77a912b285/composer.json#L5
---
 pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
index 2be9158c4329..d70d41a2f33a 100644
--- a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
+++ b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
@@ -31,7 +31,7 @@ php.buildComposerProject2 (finalAttrs: {
     description = "Development Nextcloud app to enable apps to use hot module reloading";
     homepage = "https://github.com/nextcloud/hmr_enabler";
     changelog = "https://github.com/nextcloud/hmr_enabler/blob/master/CHANGELOG.md";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ onny ];
   };
 
