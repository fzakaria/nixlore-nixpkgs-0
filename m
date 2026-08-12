From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lfk: 0.14.19 -> 0.19.18
Date: Wed, 12 Aug 2026 19:42:14 +0000
Message-ID: <552026.patch.1b57dd41d86e@nixpkgs.nixlore.dev>
In-Reply-To: <552026@nixpkgs.nixlore.dev>
References: <552026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552026/commits/1b57dd41d86eb81e50ddd540dd075aa44a2f2094
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lf/lfk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lf/lfk/package.nix b/pkgs/by-name/lf/lfk/package.nix
index f3de7966005c..62157ab70ab0 100644
--- a/pkgs/by-name/lf/lfk/package.nix
+++ b/pkgs/by-name/lf/lfk/package.nix
@@ -6,17 +6,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "lfk";
-  version = "0.14.19";
+  version = "0.19.18";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "janosmiko";
     repo = "lfk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-57bAYTU6/Fv7jbKK+RAbITECl4hYQzS2kkn7bytnW+Y=";
+    hash = "sha256-94fSJOQ+BOwHtvT9H+rBh1vFwdUoGK+mMMjRBHS/V9M=";
   };
 
-  vendorHash = "sha256-WYx/eMArAsiyfEvrBZmTfK2ABxX2X1VQEtDCxC+UyP8=";
+  vendorHash = "sha256-e6+7h3r8vbghd9OEsGTklUYqo/UoZ6giebJY2YMszwU=";
 
   ldflags = [ "-s" ];
 
