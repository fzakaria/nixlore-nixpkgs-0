From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] kimai: 2.56.0 -> 2.57.0
Date: Mon, 25 May 2026 16:12:13 +0000
Message-ID: <524084.patch.fbcc06192cd9@nixpkgs.nixlore.dev>
In-Reply-To: <524084@nixpkgs.nixlore.dev>
References: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084/commits/fbcc06192cd933fac61b74d3bab2bc83b763b0fa
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[peathot@hotmail.com: correct vendorHash for NixOS 25.11]

(cherry picked from commit 39c9142f837a4393ec8954fd4a0a0d5fb0da08b5)
---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 926792664c1d..9d4fa9153c2a 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.56.0";
+  version = "2.57.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-rax67E/Zr50ejSAjA4Aa1NDsAbJYuAAE4k8hji5UhOg=";
+    hash = "sha256-WbZivDI5xU/pM52yFvG6vMK3LaCjbLoJGNFP3Exb8qc=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-cvywDnVe94RatDBO4ypp16EMUH+mZtggV9y7CyCjXEU=";
+  vendorHash = "sha256-e0k4u7AZJz5RqcrY5gmz0NBhuH2w+cCwzjBScuhcX9w=";
 
   composerNoPlugins = false;
 
