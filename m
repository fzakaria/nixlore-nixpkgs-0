From: "Sapi" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: 0.28.0 -> 0.29.1
Date: Tue, 23 Jun 2026 21:44:14 +0000
Message-ID: <534746.patch.fa7f6cdcf9d7@nixpkgs.nixlore.dev>
In-Reply-To: <534746@nixpkgs.nixlore.dev>
References: <534746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534746/commits/fa7f6cdcf9d729e8b574653d7bff2db2c9cbf3cc
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/headscale/package.nix b/pkgs/by-name/he/headscale/package.nix
index 6eb54176001a..2322eb46f773 100644
--- a/pkgs/by-name/he/headscale/package.nix
+++ b/pkgs/by-name/he/headscale/package.nix
@@ -11,13 +11,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "headscale";
-  version = "0.28.0";
+  version = "0.29.1";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gR5kOFv4/+87mOhMYjejBMhZlrwYhABZpG0zjIL5vtI=";
+    hash = "sha256-b8/QaQTRNR9ruzF8RCjU1YGtxUirBYr3Hy4eb+dSU90=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
       --replace-fail 'Commit:    "unknown"' 'Commit: "${finalAttrs.src.tag}"'
   '';
 
-  vendorHash = "sha256-jkeB9XUTEGt58fPOMpE4/e3+JQoMQTgf0RlthVBmfG0=";
+  vendorHash = "sha256-fzKyXNMw/2yAEhaTZu0n1NXatPO2IP0HFA2ey1vZIYM=";
 
   subPackages = [ "cmd/headscale" ];
 
