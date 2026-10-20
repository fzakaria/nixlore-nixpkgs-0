From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: 1.0.64 -> 1.0.65
Date: Tue, 20 Oct 2026 15:40:13 +0000
Message-ID: <576452.patch.a52c4db7f896@nixpkgs.nixlore.dev>
In-Reply-To: <576452@nixpkgs.nixlore.dev>
References: <576452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576452/commits/a52c4db7f896dd7ad6929c0cca54093933a7f97f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk-workspace-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
index 7d56a75c2194..75b46a0fb188 100644
--- a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dingtalk-workspace-cli";
-  version = "1.0.64";
+  version = "1.0.65";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "DingTalk-Real-AI";
     repo = "dingtalk-workspace-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5HcfLV8Msw8PvVUNtlnjLbXnnDIzOk52sGNg9hP7Elo=";
+    hash = "sha256-QGnZp8dqI1K/SgwmZBUr1Um3w70iScsjoNjd5+4viu0=";
   };
 
   proxyVendor = true;
