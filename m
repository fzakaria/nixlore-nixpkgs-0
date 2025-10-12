From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloudPackages.apps.hmr_enabler: fix vendorHash
Date: Sun, 12 Oct 2025 16:36:31 +0000
Message-ID: <451392.patch.597e71346744@nixpkgs.nixlore.dev>
In-Reply-To: <451392@nixpkgs.nixlore.dev>
References: <451392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451392/commits/597e713467447ef5c38b81a725cc1d0bbb17ac02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a1ef2e8df99a60c911425dede5c3495a6ac7a91)
---
 pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
index 5dac30fa2d62..99a88fe25315 100644
--- a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
+++ b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
@@ -19,7 +19,7 @@ php.buildComposerProject2 (finalAttrs: {
 
   composerNoDev = false;
 
-  vendorHash = "sha256-H+yxviMYc6AuerhYtcHRluRWdS1mmqcSMlN2Q24G1m8=";
+  vendorHash = "sha256-KWvHgPeTLy/a6NusLpKBgYJWjSzc+MNF7cE5u31JqKs=";
 
   postInstall = ''
     chmod -R u+w $out/share
