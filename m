From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] darwin.network_cmds: 730.80.3 -> 741.100.2
Date: Sun, 24 May 2026 18:36:23 +0000
Message-ID: <523715.patch.fa3f4140fc68@nixpkgs.nixlore.dev>
In-Reply-To: <523715@nixpkgs.nixlore.dev>
References: <523715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523715/commits/fa3f4140fc680348ef1dfca72d90c6610b6b024a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/network_cmds/compare/network_cmds-730.80.3...network_cmds-741.100.2
(cherry picked from commit 362d374daf44df736ebbbd86288f66669476cd4f)
---
 pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix | 3 +++
 pkgs/os-specific/darwin/sourceRelease/versions.json         | 4 ++--
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
index 1504ebf59590..51455f86897f 100644
--- a/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ne/network_cmds/package.nix
@@ -119,6 +119,9 @@ let
       #include <${xnuHeaders}/include/netinet6/nd6.h>
       EOF
 
+      install -D -t "$out/include/netkey" \
+        '${xnuHeaders}/include/netkey/keysock_private.h'
+
       install -D -t "$out/include/os" \
         '${xnuHeaders}/Library/Frameworks/Kernel.framework/PrivateHeaders/os/atomic_private.h' \
         '${xnuHeaders}/Library/Frameworks/Kernel.framework/PrivateHeaders/os/atomic_private_arch.h' \
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index 6e4f2b81be0d..39acfc776ad4 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -236,8 +236,8 @@
     "version": "45"
   },
   "network_cmds": {
-    "hash": "sha256-WlO668xfWOJk9QkTDJBqBVfXK52yg2Ofdjcdk6pQvIo=",
-    "version": "730.80.3"
+    "hash": "sha256-GXtGhkmTrpYHZj5ufpx2aOMRTMjCe8/H425OWBluKeU=",
+    "version": "741.100.2"
   },
   "objc4": {
     "hash": "sha256-vonl+pqJurD7ozdZ8AQokvtlgKXCk+BP/vFfoyGJiUQ=",
