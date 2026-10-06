From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/37] azure-cli: 2.89.0 -> 2.90.0
Date: Tue, 06 Oct 2026 09:05:05 +0000
Message-ID: <570816.patch.eb8031ecdcde@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/eb8031ecdcdef006cbcf1ef77e796099a4cf0da5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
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
