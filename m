From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] kimai: 2.55.0 -> 2.56.0
Date: Mon, 25 May 2026 16:12:12 +0000
Message-ID: <524084.patch.779085633617@nixpkgs.nixlore.dev>
In-Reply-To: <524084@nixpkgs.nixlore.dev>
References: <524084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524084/commits/779085633617232be6d39e5718d03c79deee0ba6
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[peathot@hotmail.com: correct vendorHash for NixOS 25.11]

(cherry picked from commit 7fa1eb373833c5a7546d3b94bdc87c9b2e41e136)
---
 pkgs/by-name/ki/kimai/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
index 4b5d9084a7bf..926792664c1d 100644
--- a/pkgs/by-name/ki/kimai/package.nix
+++ b/pkgs/by-name/ki/kimai/package.nix
@@ -7,13 +7,13 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "kimai";
-  version = "2.55.0";
+  version = "2.56.0";
 
   src = fetchFromGitHub {
     owner = "kimai";
     repo = "kimai";
     tag = finalAttrs.version;
-    hash = "sha256-p4Y5hCWr5BVOGYUJtFJhhDftm+A/CWxbdBhPgOR1TcY=";
+    hash = "sha256-rax67E/Zr50ejSAjA4Aa1NDsAbJYuAAE4k8hji5UhOg=";
   };
 
   php = php.buildEnv {
@@ -38,7 +38,7 @@ php.buildComposerProject2 (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-KgJpeqaG0uPNiFCUbg8CLE9wL7gmOQB7d8ax56zVZNk=";
+  vendorHash = "sha256-cvywDnVe94RatDBO4ypp16EMUH+mZtggV9y7CyCjXEU=";
 
   composerNoPlugins = false;
 
