From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.castor: 1.8.1 -> 1.9.1
Date: Mon, 02 Nov 2026 04:02:45 +0000
Message-ID: <582080.patch.0e14fb8d8aba@nixpkgs.nixlore.dev>
In-Reply-To: <582080@nixpkgs.nixlore.dev>
References: <582080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582080/commits/0e14fb8d8aba97fabb32eba174241a7322dcc954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/castor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/castor/default.nix b/pkgs/development/php-packages/castor/default.nix
index 2fc870a0194c..93b83c5ffc60 100644
--- a/pkgs/development/php-packages/castor/default.nix
+++ b/pkgs/development/php-packages/castor/default.nix
@@ -11,16 +11,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "castor";
-  version = "1.8.1";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "jolicode";
     repo = "castor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-naG0SBWARro92PGUA9dAKMYCGYEA/vsXOA8inAIcXkk=";
+    hash = "sha256-lQJgkitWXO8pMS1Dt7wCp3d9krdWyF+gzvmt1zoKkxI=";
   };
 
-  vendorHash = "sha256-4YNO5dNtZnnP/UFUax/GQ+UBcIbzXfYwB7yQv6Mf7ig=";
+  vendorHash = "sha256-G1ClyhYbvHGegZKqO98vK306Qg/yV2ko8+0ADB9LiL8=";
 
   nativeBuildInputs = [
     installShellFiles
