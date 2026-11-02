From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: 1.0.65 -> 1.0.66
Date: Mon, 02 Nov 2026 12:23:43 +0000
Message-ID: <582212.patch.bf92b1391e62@nixpkgs.nixlore.dev>
In-Reply-To: <582212@nixpkgs.nixlore.dev>
References: <582212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582212/commits/bf92b1391e621f80846820762fc7620188ad759a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk-workspace-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
index 75b46a0fb188..cef3ae535d7d 100644
--- a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dingtalk-workspace-cli";
-  version = "1.0.65";
+  version = "1.0.66";
 
   __structuredAttrs = true;
 
@@ -16,11 +16,11 @@ buildGoModule (finalAttrs: {
     owner = "DingTalk-Real-AI";
     repo = "dingtalk-workspace-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QGnZp8dqI1K/SgwmZBUr1Um3w70iScsjoNjd5+4viu0=";
+    hash = "sha256-PsiDPeU9yBAyJVPrjWwBuMhdD7jju/P/b5oYPTkzTJA=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-1zE2scTJ11veAaH/O8ZF0ETA2UE4lhegEkSt3p9ix+8=";
+  vendorHash = "sha256-RYQ78aqd64YNDGBkYXpSJZ1HJZeX5MzU7KytUnRpJmo=";
 
   subPackages = [ "cmd" ];
 
