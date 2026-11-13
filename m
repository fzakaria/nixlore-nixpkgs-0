From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-cli: 1.9.1 -> 1.10.0
Date: Fri, 13 Nov 2026 14:32:22 +0000
Message-ID: <587706.patch.a1304ac47618@nixpkgs.nixlore.dev>
In-Reply-To: <587706@nixpkgs.nixlore.dev>
References: <587706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587706/commits/a1304ac476181691306b95eb7eda1465ec277e9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/temporal-cli/package.nix b/pkgs/by-name/te/temporal-cli/package.nix
index 989e9743dec5..aecb95aee404 100644
--- a/pkgs/by-name/te/temporal-cli/package.nix
+++ b/pkgs/by-name/te/temporal-cli/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "temporal-cli";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "temporalio";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jlcJYtX+2MLuAm8lcnzSb+YbxNKoFa+gYO0VYXgafUk=";
+    hash = "sha256-o9sz85CZpAuKbXqp0IUG1t11eT9DSEWPKmPg7Rg4kAY=";
   };
 
-  vendorHash = "sha256-26KejpzCVRKVvoCZazNBi/vUyXlCgYCmHxy2AiA08vA=";
+  vendorHash = "sha256-yuPnRMuPSAzIQCaiStlz5aZRpymZCLowgcGbglhQ4JM=";
 
   __structuredAttrs = true;
 
