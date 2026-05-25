From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] kimai: 2.57.0 -> 2.58.0
Date: Mon, 25 May 2026 16:12:14 +0000
Message-ID: <524084.patch.d678082afe92@nixpkgs.nixlore.dev>
In-Reply-To: <524084@nixpkgs.nixlore.dev>
References: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084/commits/d678082afe92cad002f9a47937c7e69f974f8a28
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[peathot@hotmail.com: correct vendorHash for NixOS 25.11]

(cherry picked from commit a8b0f5bbe815e1fc4381df3284530a1f66b4e4b8)
---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 9d4fa9153c2a..ce064ea8971b 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.57.0";
+  version = "2.58.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-WbZivDI5xU/pM52yFvG6vMK3LaCjbLoJGNFP3Exb8qc=";
+    hash = "sha256-JS4Mjn8fUr9CCQiELnCVH1Arg7uk7KbRwYWF1ECuMRM=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-e0k4u7AZJz5RqcrY5gmz0NBhuH2w+cCwzjBScuhcX9w=";
+  vendorHash = "sha256-UaK0YbYERitqx6WY9nDglTBPrHjl391nAU6VFKbQzi8=";
 
   composerNoPlugins = false;
 
