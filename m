From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clusterctl: 1.13.4 -> 1.14.4
Date: Tue, 11 Aug 2026 20:20:53 +0000
Message-ID: <551603.patch.945e03ef4aec@nixpkgs.nixlore.dev>
In-Reply-To: <551603@nixpkgs.nixlore.dev>
References: <551603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551603/commits/945e03ef4aec013365657489a040d2f74da9ea02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clusterctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clusterctl/package.nix b/pkgs/by-name/cl/clusterctl/package.nix
index 047d640963a7..30585313de88 100644
--- a/pkgs/by-name/cl/clusterctl/package.nix
+++ b/pkgs/by-name/cl/clusterctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "clusterctl";
-  version = "1.13.4";
+  version = "1.14.4";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "cluster-api";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x/u4lWacCz3GpUCyC8ty4nPPQblEs9G7vucqSJSupEQ=";
+    hash = "sha256-aZmOWem2J8Txwr++IazF+/b8eh3En8TFW77hXQk5oao=";
   };
 
-  vendorHash = "sha256-73hCBGzE9LB59L+GurlZeTV6K/FLJgtjQc3ku4JR+iM=";
+  vendorHash = "sha256-vyoFA/ag8FvirVfS7hwZeKxV/BJXTjJwWxvQvMW8zZE=";
 
   subPackages = [ "cmd/clusterctl" ];
 
