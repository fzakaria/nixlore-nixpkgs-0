From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloudPackages.apps.hmr_enabler: fix vendorHash
Date: Sat, 11 Oct 2025 22:01:42 +0000
Message-ID: <451148.patch.8a1ef2e8df99@nixpkgs.nixlore.dev>
In-Reply-To: <451148@nixpkgs.nixlore.dev>
References: <451148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451148/commits/8a1ef2e8df99a60c911425dede5c3495a6ac7a91
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
index 93cd5cbd4f56..2be9158c4329 100644
--- a/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
+++ b/pkgs/servers/nextcloud/packages/apps/hmr_enabler.nix
@@ -19,7 +19,7 @@ php.buildComposerProject2 (finalAttrs: {
 
   composerNoDev = false;
 
-  vendorHash = "sha256-H+yxviMYc6AuerhYtcHRluRWdS1mmqcSMlN2Q24G1m8=";
+  vendorHash = "sha256-KWvHgPeTLy/a6NusLpKBgYJWjSzc+MNF7cE5u31JqKs=";
 
   postInstall = ''
     chmod -R u+w $out/share
