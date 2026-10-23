From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixl: fix build
Date: Fri, 23 Oct 2026 11:59:51 +0000
Message-ID: <577817.patch.bc1fc51e0e5d@nixpkgs.nixlore.dev>
In-Reply-To: <577817@nixpkgs.nixlore.dev>
References: <577817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577817/commits/bc1fc51e0e5d61ab9e3db4c2ef304aa216a2d146
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
index 6f9c40c5350c..0a9652c48d14 100644
--- a/pkgs/by-name/ni/nixl/package.nix
+++ b/pkgs/by-name/ni/nixl/package.nix
@@ -20,6 +20,7 @@
   libfabric,
   liburing,
   numactl,
+  rdma-core,
   taskflow,
   tomlplusplus,
   ucx,
@@ -86,6 +87,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     libfabric
     liburing
     numactl
+    rdma-core
     taskflow
     tomlplusplus
     ucx
