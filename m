From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kimai: 2.67.0 -> 2.70.2
Date: Sun, 11 Oct 2026 21:41:46 +0000
Message-ID: <572979.patch.c1327c233564@nixpkgs.nixlore.dev>
In-Reply-To: <572979@nixpkgs.nixlore.dev>
References: <572979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572979/commits/c1327c233564d31e35c943feb43c148f82992e28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index c469628eadc9..3714adf417e6 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.67.0";
+  version = "2.70.2";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-yeQFo6rwtsRL32Pw+o4uXeS80Hyij4MENtdMybq5WMU=";
+    hash = "sha256-u5NjSChVD4iWQ4E3sFvAOCr45Laz5hAPdwXQ6TrTNR0=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-VV4+pcMuxy0Xq31aq8J51xHUrt/6Bn4bDNb69OOFSo4=";
+  vendorHash = "sha256-PvUUh0aUusmZdLsrRylU4et2WH9fFa4+cmq9efnh858=";
 
   composerNoPlugins = false;
   postInstall = ''
