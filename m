From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tflint: 0.64.0 -> 0.65.0
Date: Fri, 23 Oct 2026 01:09:23 +0000
Message-ID: <577598.patch.c7b65a12bcdc@nixpkgs.nixlore.dev>
In-Reply-To: <577598@nixpkgs.nixlore.dev>
References: <577598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577598/commits/c7b65a12bcdcdc43c178447ee6b13c47ae2670dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tflint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tf/tflint/package.nix b/pkgs/by-name/tf/tflint/package.nix
index 40b48d632870..ddb5c21647c7 100644
--- a/pkgs/by-name/tf/tflint/package.nix
+++ b/pkgs/by-name/tf/tflint/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tflint";
-  version = "0.64.0";
+  version = "0.65.0";
 
   src = fetchFromGitHub {
     owner = "terraform-linters";
     repo = "tflint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5ure5MysZsMcie75ox3gWEETqhor8wRqylQweuDu1qQ=";
+    hash = "sha256-eI2tNhxYMd+jzWvkFkAGWYOEZPd5oJeZc4ap8qg5bMM=";
   };
 
-  vendorHash = "sha256-o59/JqIywhqKMkcyq/r1XRE9ldk/dE2v3Qj9IXq0G8s=";
+  vendorHash = "sha256-Rfabyb8HdiMLsH6RiQrMfbtE2TzjnnJbEfm/hnkLTkY=";
 
   doCheck = false;
 
