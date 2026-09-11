From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkit-stdin-agent: 0.3.2 -> 0.3.3
Date: Fri, 11 Sep 2026 19:27:57 +0000
Message-ID: <562374.patch.019366a37cb7@nixpkgs.nixlore.dev>
In-Reply-To: <562374@nixpkgs.nixlore.dev>
References: <562374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562374/commits/019366a37cb7a7e3112125b56fc69348e6a89d9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit-stdin-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix
index 9f9cffd49fc5..66f5f6be92ff 100644
--- a/pkgs/by-name/po/polkit-stdin-agent/package.nix
+++ b/pkgs/by-name/po/polkit-stdin-agent/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkit-stdin-agent";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "r-vdp";
     repo = "polkit-stdin-agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8eqom9btX5JnlOGzeQLPPSop9MSGqfIeBC4XAHCReCs=";
+    hash = "sha256-FXs8es49fpRBDz3//ryZtFKsROa7rcJJwRIeuS5zBwo=";
   };
 
-  cargoHash = "sha256-BDPVpF+nIHCmZwUZNp6fzUL60NXWrz+eacDNTgFU+AA=";
+  cargoHash = "sha256-TbvJit+xbT7IIv7/uxXIKGjgEmVUwwdKfb4ptMQEztM=";
 
   strictDeps = true;
   __structuredAttrs = true;
