From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ceph: no null defaults
Date: Fri, 27 Feb 2026 04:45:57 +0000
Message-ID: <494583.patch.24b84ecea968@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583/commits/24b84ecea9683feed5158ad9d307fddd6ebb09a7
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/ceph.nix | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index e3c3beb55a57..44b1204b9b2d 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -64,22 +64,22 @@
   zstd,
 
   # Optional Dependencies
-  curl ? null,
-  expat ? null,
-  fuse ? null,
-  libatomic_ops ? null,
-  libedit ? null,
-  libs3 ? null,
-  yasm ? null,
+  curl,
+  expat,
+  fuse,
+  libatomic_ops,
+  libedit,
+  libs3,
+  yasm,
 
   # Mallocs
-  gperftools ? null,
-  jemalloc ? null,
+  gperftools,
+  jemalloc,
 
   # Crypto Dependencies
-  cryptopp ? null,
-  nspr ? null,
-  nss ? null,
+  cryptopp,
+  nspr,
+  nss,
 
   # Linux Only Dependencies
   linuxHeaders,
@@ -90,9 +90,9 @@
   keyutils,
   rdma-core,
   rabbitmq-c,
-  libaio ? null,
-  libxfs ? null,
-  liburing ? null,
+  libaio,
+  libxfs,
+  liburing,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
