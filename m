From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.102.0 -> 2.102.1
Date: Wed, 21 Oct 2026 23:15:13 +0000
Message-ID: <577101.patch.2b057d20109c@nixpkgs.nixlore.dev>
In-Reply-To: <577101@nixpkgs.nixlore.dev>
References: <577101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577101/commits/2b057d20109c3bc176da54ab1a8fb2a08542b6b9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d351ce8d3f930e5c6cc8256a3e40f2e8971247a6)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 2774bd8ce128..630da2420516 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.102.0";
+  version = "2.102.1";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9H1Y+e1V4n9hEHa6B/mrygThbfITN+JyG8DSzXJTfYU=";
+    hash = "sha256-yc63APqTd5a/caRoU1qmNm5zv1eYlJ1QW/s28+OIfPI=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-hsG6wc7AfgPZhkWwO8Xzu4yR54Rp5+Z6yeTjwnI9S+o=";
+  vendorHash = "sha256-l49T5ZXrXmeFcwT4lWeK4i3/pXv/Y7Btqd1Wwb+lJT8=";
 
   nativeBuildInputs = [
     installShellFiles
