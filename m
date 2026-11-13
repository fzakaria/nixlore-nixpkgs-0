From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: 1.0.66 -> 1.0.68
Date: Fri, 13 Nov 2026 21:48:36 +0000
Message-ID: <587857.patch.a93957381107@nixpkgs.nixlore.dev>
In-Reply-To: <587857@nixpkgs.nixlore.dev>
References: <587857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587857/commits/a93957381107b89c0014abb6f7e41073f0aefdd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk-workspace-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
index cef3ae535d7d..ee30ab14cd74 100644
--- a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dingtalk-workspace-cli";
-  version = "1.0.66";
+  version = "1.0.68";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "DingTalk-Real-AI";
     repo = "dingtalk-workspace-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PsiDPeU9yBAyJVPrjWwBuMhdD7jju/P/b5oYPTkzTJA=";
+    hash = "sha256-2YlA7MeVLuY7u+Ir7execolxwAVKHOtZKLlcrPe1/oM=";
   };
 
   proxyVendor = true;
