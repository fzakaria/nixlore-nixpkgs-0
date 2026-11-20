From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.104.0 -> 2.105.0
Date: Fri, 20 Nov 2026 03:57:01 +0000
Message-ID: <590728.patch.63f38ac14d9e@nixpkgs.nixlore.dev>
In-Reply-To: <590728@nixpkgs.nixlore.dev>
References: <590728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590728/commits/63f38ac14d9e65f1a2190fc4855bbde953c51fd0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cli/cli/compare/v2.104.0...v2.105.0

Changelog: https://github.com/cli/cli/releases/tag/v2.105.0
(cherry picked from commit 6e453b6612fd9ed898c57c65df0952c57124c85f)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 41b8008f2bfd..e2cc48705c72 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.104.0";
+  version = "2.105.0";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DkspgQoWfbWi+jWR5U9Zyo9dnDFsFtYTLNe+5QHoK5c=";
+    hash = "sha256-Jg6Vo2KjHus46atQPcAKqUzah+HQOpzIgq6Q8uRvfps=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-ggv4DIkA25qacx65RZ2mPWpbTcbl4KaZoj+JEkfwPXI=";
+  vendorHash = "sha256-uCWXmiLubzBmBmhU1m8/t5kJbKHpseTNlPq7JE6HUvU=";
 
   nativeBuildInputs = [
     installShellFiles
