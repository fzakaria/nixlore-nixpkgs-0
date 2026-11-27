From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-vault: 7.18.0 -> 7.19.3
Date: Fri, 27 Nov 2026 07:55:08 +0000
Message-ID: <594006.patch.909ce145a895@nixpkgs.nixlore.dev>
In-Reply-To: <594006@nixpkgs.nixlore.dev>
References: <594006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594006/commits/909ce145a895d6a9bbd447bcc4203d74c737fd1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-vault/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/aws-vault/package.nix b/pkgs/by-name/aw/aws-vault/package.nix
index 4421612850a1..e8be965de18b 100644
--- a/pkgs/by-name/aw/aws-vault/package.nix
+++ b/pkgs/by-name/aw/aws-vault/package.nix
@@ -10,17 +10,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "aws-vault";
-  version = "7.18.0";
+  version = "7.19.3";
 
   src = fetchFromGitHub {
     owner = "ByteNess";
     repo = "aws-vault";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yV9cl6C/NFbQI3836jN5wW2TnyJVsWilTqcQyzzXgNc=";
+    hash = "sha256-3zhXkXP4W9oWdqaS8KW+QciYarzR3zLiePKZvP/7Dfg=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-CgEs9Svr8YnWPc0hju4bjs4yYXsAgw6Jy8ul7y/lzWQ=";
+  vendorHash = "sha256-zdTMrnOuQ5kbaaKAzAA1SU8d/MzOIeqfXZqjA0m3Erc=";
 
   nativeBuildInputs = [
     installShellFiles
