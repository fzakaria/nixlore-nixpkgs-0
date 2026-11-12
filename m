From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh: 2.103.3 -> 2.104.0
Date: Thu, 12 Nov 2026 21:56:24 +0000
Message-ID: <587396.patch.10e430baa4d3@nixpkgs.nixlore.dev>
In-Reply-To: <587396@nixpkgs.nixlore.dev>
References: <587396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587396/commits/10e430baa4d3118b02063d87abfc899a5bf7dd42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c75e523b8720f4de9d201b32beb50b96b0a73f76)
---
 pkgs/by-name/gh/gh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 291ac3c6931d..41b8008f2bfd 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -14,7 +14,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gh";
-  version = "2.103.3";
+  version = "2.104.0";
 
   __structuredAttrs = true;
   separateDebugInfo = true;
@@ -23,14 +23,14 @@ buildGo127Module (finalAttrs: {
     owner = "cli";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wg8m6G5DbDk//nw7IEbR+ZcVG9TTFSzJ5cYJkGjhHMw=";
+    hash = "sha256-DkspgQoWfbWi+jWR5U9Zyo9dnDFsFtYTLNe+5QHoK5c=";
 
     postCheckout = ''
       git -C "$out" log -1 --pretty=%ct > $out/SOURCE_DATE_EPOCH
     '';
   };
 
-  vendorHash = "sha256-e9E2iTwF8kYNgW7Vs5upQBD2VT2lJ4dZcUDUk+igq/Y=";
+  vendorHash = "sha256-ggv4DIkA25qacx65RZ2mPWpbTcbl4KaZoj+JEkfwPXI=";
 
   nativeBuildInputs = [
     installShellFiles
