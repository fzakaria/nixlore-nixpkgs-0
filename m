From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] kimai: 2.46.0 -> 2.47.0
Date: Mon, 25 May 2026 16:12:07 +0000
Message-ID: <524084.patch.e98d050c7a1a@nixpkgs.nixlore.dev>
In-Reply-To: <524084@nixpkgs.nixlore.dev>
References: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084/commits/e98d050c7a1a5e058edf62fd09a68a47e352f7ff
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[peathot@hotmail.com: correct vendorHash for NixOS 25.11]

(cherry picked from commit 8bd3b40b1618d180b4bf37a0ca125e23453a0073)
---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index f796c8d104ef..e09f4ec05061 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.46.0";
+  version = "2.47.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-sZjDl3nQ4i5KVnM2fLVvaQxMlE225q7EBkgFmTn+ugc=";
+    hash = "sha256-aMvgioXuKZWstkslfX8bFuxBpTo9F3VHl9aqyNPDMFQ=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-GuaPJVE97WHediCi7kbGk/CqDR55H5lkpz/QHiBSk7A=";
+  vendorHash = "sha256-TDIACTf64ObdG74ynySyMn2/FqbydNVa+a2twtcOYJQ=";
 
   composerNoPlugins = false;
 
