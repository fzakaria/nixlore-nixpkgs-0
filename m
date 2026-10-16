From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud: 1.70.0 -> 1.71.0
Date: Fri, 16 Oct 2026 23:39:05 +0000
Message-ID: <575038.patch.7af1941c3398@nixpkgs.nixlore.dev>
In-Reply-To: <575038@nixpkgs.nixlore.dev>
References: <575038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575038/commits/7af1941c3398d5b8822eec1da732448cbb9dc3d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hc/hcloud/package.nix b/pkgs/by-name/hc/hcloud/package.nix
index 775d8b71018f..165ed59460a9 100644
--- a/pkgs/by-name/hc/hcloud/package.nix
+++ b/pkgs/by-name/hc/hcloud/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "hcloud";
-  version = "1.70.0";
+  version = "1.71.0";
 
   src = fetchFromGitHub {
     owner = "hetznercloud";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aPp8Yso/jURZbm4iKkdEcNqrrqK5SrTg6g7v12KPHGo=";
+    hash = "sha256-REMyUyJl9DqI2NTDBW84OLxWWalWwtOUzJuWhmYO5eA=";
   };
 
-  vendorHash = "sha256-JruFGjUz+8ecnHBc6Z19GYD/86CBrTijFSWQgVq1Hhc=";
+  vendorHash = "sha256-uxzMOcFwafH7nwx84DxJFA3m1CVHhCXZ4cDngxGbVU8=";
 
   ldflags = [
     "-s"
