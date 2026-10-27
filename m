From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtracefs: 1.8.3 -> 1.8.4
Date: Tue, 27 Oct 2026 14:45:58 +0000
Message-ID: <579681.patch.505530d889b7@nixpkgs.nixlore.dev>
In-Reply-To: <579681@nixpkgs.nixlore.dev>
References: <579681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579681/commits/505530d889b7a03dd104f18c90fc427e4fc6f8e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtracefs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtracefs/package.nix b/pkgs/by-name/li/libtracefs/package.nix
index bd83e3469db2..69cac9e47593 100644
--- a/pkgs/by-name/li/libtracefs/package.nix
+++ b/pkgs/by-name/li/libtracefs/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtracefs";
-  version = "1.8.3";
+  version = "1.8.4";
 
   src = fetchzip {
     url = "https://git.kernel.org/pub/scm/libs/libtrace/libtracefs.git/snapshot/libtracefs-libtracefs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-uN4alsOmj7IFUL2IJSHbgBiztv2Sq0+MktQiRByvhK0=";
+    hash = "sha256-5cQ8Iaz4fr9qcbf5aXDmxqPpHqgQ1LWiUUvuCpT6NRs=";
   };
 
   postPatch = ''
