From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] etcd_3_4: 3.4.44 -> 3.4.45
Date: Mon, 08 Jun 2026 18:43:46 +0000
Message-ID: <529624.patch.366a0a98ab7f@nixpkgs.nixlore.dev>
In-Reply-To: <529624@nixpkgs.nixlore.dev>
References: <529624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529624/commits/366a0a98ab7fcd9a3895f0ab996f91d0899d94eb
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/etcd-io/etcd/compare/v3.4.44...v3.4.45
(cherry picked from commit 8487e31f4c1a79da15f61eeb141e6698b30e516f)
---
 pkgs/by-name/et/etcd_3_4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_4/package.nix b/pkgs/by-name/et/etcd_3_4/package.nix
index 600ddc85aa25..4aa1160b36f8 100644
--- a/pkgs/by-name/et/etcd_3_4/package.nix
+++ b/pkgs/by-name/et/etcd_3_4/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "etcd";
-  version = "3.4.44";
+  version = "3.4.45";
 
   src = fetchFromGitHub {
     owner = "etcd-io";
     repo = "etcd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-56V9cAlFiCdDm3X8lBJmjwj1HVRNihrCzIV0r0XEMHk=";
+    hash = "sha256-GvhejN7+woYK7UBNguzEaO6rqAbT7Vbwl5nFmI/F6Sc=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-DqKVZ4Z2RMRwi4Z/6Rh3SE6NSyuHePSYrIM7sPyPC74=";
+  vendorHash = "sha256-0xIK71sAwMzzSaN2lFKKdGtDKWYtL25x5GDoO6bO0wI=";
 
   preBuild = ''
     go mod tidy
