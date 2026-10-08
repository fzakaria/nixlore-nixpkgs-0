From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gitlab-assets: Download more RAM
Date: Thu, 08 Oct 2026 06:20:16 +0000
Message-ID: <571621.patch.96605bec0f4b@nixpkgs.nixlore.dev>
In-Reply-To: <571621@nixpkgs.nixlore.dev>
References: <571621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571621/commits/96605bec0f4b7c1fa663f910a23c7ca4eda0d4ba
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cf9bacbaf460154a55305057fecc83d891ecf66)
---
 pkgs/by-name/gi/gitlab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab/package.nix b/pkgs/by-name/gi/gitlab/package.nix
index 13b2c589ce27..b1ebf3b39840 100644
--- a/pkgs/by-name/gi/gitlab/package.nix
+++ b/pkgs/by-name/gi/gitlab/package.nix
@@ -346,7 +346,7 @@ let
       SKIP_FRONTEND_ISLANDS_BUILD = lib.optionalString (!gitlabEnterprise) "true";
 
       SKIP_YARN_INSTALL = 1;
-      NODE_OPTIONS = "--max-old-space-size=8192";
+      NODE_OPTIONS = "--max-old-space-size=16384";
     };
 
     postConfigure = ''
