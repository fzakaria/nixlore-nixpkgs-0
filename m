From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.4.108 -> 0.4.111
Date: Mon, 05 Oct 2026 09:13:25 +0000
Message-ID: <570444.patch.49acc09b1e4e@nixpkgs.nixlore.dev>
In-Reply-To: <570444@nixpkgs.nixlore.dev>
References: <570444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570444/commits/49acc09b1e4eaeb488675e1ddbeaa1786337a6fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 588905f5ce1f..07f4452d28b0 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.4.108";
+  version = "0.4.111";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -22,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-S8MzbGH4VPGTvP2NCvzocTNCnWbj3YdyhZTPePiNY18=";
+    hash = "sha256-5FXBwXheYsG8dz5rP0WEdcn4ll84QpBImcoXgCNQXz8=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-AZ+SBYxYFffKKGrp3slxDyNdwCH/zUHurYYXv/ElG9U=";
+  vendorHash = "sha256-Td/SSBvTTz4SwGwQEauNMz5o43/o347bm7+uLG5cAa0=";
 
   subPackages = [ "." ];
 
