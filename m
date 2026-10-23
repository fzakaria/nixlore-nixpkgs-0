From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcd_3_7: 3.7.2 -> 3.7.3
Date: Fri, 23 Oct 2026 01:39:06 +0000
Message-ID: <577613.patch.2b138d507564@nixpkgs.nixlore.dev>
In-Reply-To: <577613@nixpkgs.nixlore.dev>
References: <577613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577613/commits/2b138d5075649f2928af11fd63d07a765bef8ebc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etcd_3_7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etcd_3_7/package.nix b/pkgs/by-name/et/etcd_3_7/package.nix
index 7597bb6c07ef..325774dec676 100644
--- a/pkgs/by-name/et/etcd_3_7/package.nix
+++ b/pkgs/by-name/et/etcd_3_7/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "etcd";
-  version = "3.7.2";
+  version = "3.7.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,12 +21,12 @@ buildGoModule (finalAttrs: {
     owner = "etcd-io";
     repo = "etcd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lpdEpc8jNaZcOX004B1f42VlKmN5XwGgVcEBJYyDeMk=";
+    hash = "sha256-+MNq3Ucj0qYXLOclSHhxISnoham07Vbs+K8Qyx/CSXk=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-hCzGZAzBUGZQzd/f6Bnl3x6tteuIA+sekCiSLyKuyuA=";
+  vendorHash = "sha256-i5lFN/ZmEh67mgpyfLPNX/IpGJ4SYjql00fvlQ1p9pg=";
 
   overrideModAttrs = _: {
     buildPhase = ''
