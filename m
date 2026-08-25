From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] out-of-tree: 2.1.1 -> 2.1.2
Date: Tue, 25 Aug 2026 19:51:19 +0000
Message-ID: <556508.patch.2053cd0fcc9e@nixpkgs.nixlore.dev>
In-Reply-To: <556508@nixpkgs.nixlore.dev>
References: <556508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556508/commits/2053cd0fcc9e85f315d40ad5cd16d09bd5ebe72c
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/out-of-tree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ou/out-of-tree/package.nix b/pkgs/by-name/ou/out-of-tree/package.nix
index fa8ebb472840..26538f7f6cf2 100644
--- a/pkgs/by-name/ou/out-of-tree/package.nix
+++ b/pkgs/by-name/ou/out-of-tree/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "out-of-tree";
-  version = "2.1.1";
+  version = "2.1.2";
 
   nativeBuildInputs = [ makeWrapper ];
 
   src = fetchgit {
     tag = "v${finalAttrs.version}";
     url = "https://code.dumpstack.io/tools/out-of-tree.git";
-    hash = "sha256-XzO8NU7A5m631PjAm0F/K7qLrD+ZDSdHXaNowGaZAPo=";
+    hash = "sha256-vf4XxyeJq1BPSYpqQiB5DMfbZdMbwsSsZhLWfaD6BB4=";
   };
 
   vendorHash = "sha256-p1dqzng3ak9lrnzrEABhE1TP1lM2Ikc8bmvp5L3nUp0=";
