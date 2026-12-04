From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] rdma-core: 65.0 -> 66.0
Date: Fri, 04 Dec 2026 11:44:42 +0000
Message-ID: <597473.patch.fd38c7ac4398@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/fd38c7ac43989a44f1ab032b8ed92b6baf203591
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114442.ZJFdiVCPtzYRqDzUvmBVP7lLlseFw3OoOCqJyRW1oUI@z>

(cherry picked from commit 20d8cfcb3010c6944d24a490249d006a612d6cb6)
---
 pkgs/by-name/rd/rdma-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rd/rdma-core/package.nix b/pkgs/by-name/rd/rdma-core/package.nix
index 515dbc0992e2..ffed7bf3ba46 100644
--- a/pkgs/by-name/rd/rdma-core/package.nix
+++ b/pkgs/by-name/rd/rdma-core/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rdma-core";
-  version = "65.0";
+  version = "66.0";
 
   # Use release tarball instead of git sources (contains pre-built man pages and avoids Pandoc dependency)
   src = fetchurl {
     url = "https://github.com/linux-rdma/rdma-core/releases/download/v${finalAttrs.version}/rdma-core-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jrk8FHQBRuBMKKwlh04Qa2HH06tmo20HCZ6TiYXvBoA=";
+    hash = "sha256-oD+tuytSNQV0P/APTg+G07/W4L6s8zA1ex36j72dJGs=";
   };
 
   __structuredAttrs = true;
