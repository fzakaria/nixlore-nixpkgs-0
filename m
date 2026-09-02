From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: 2.89.1 -> 2.90.0
Date: Wed, 02 Sep 2026 04:26:59 +0000
Message-ID: <558997.patch.835a3ecf9777@nixpkgs.nixlore.dev>
In-Reply-To: <558997@nixpkgs.nixlore.dev>
References: <558997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558997/commits/835a3ecf9777c4fd1d4d2c9aaf490f3cbeaea541
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index ec2fff121851..073405f4724f 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.89.1";
+  version = "2.90.0";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     tag = "azure-cli-${version}";
-    hash = "sha256-05P5z7qzdj5++yu0HELQbp3lnslfNgzRHkU5Sw/pwfw=";
+    hash = "sha256-JPeOZCRJKXuGpofkXzfNfEBvPfey7/fiYxnUA4zuowk=";
   };
 
   # put packages that needs to be overridden in the py package scope
