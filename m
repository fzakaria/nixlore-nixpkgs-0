From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinecone: 0.11.0-unstable-2023-08-10 -> 0.11.0-unstable-2025-03-04
Date: Wed, 17 Sep 2025 19:34:50 +0000
Message-ID: <443839.patch.54a30209b25d@nixpkgs.nixlore.dev>
In-Reply-To: <443839@nixpkgs.nixlore.dev>
References: <443839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443839/commits/54a30209b25d16d1e84e0b7044d2f0c0252be8cb
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch bumps to the latest commit on main, including a fix for
https://github.com/advisories/GHSA-fr62-mg2q-7wqv.

Go has also been pinned to 1.24 to mitigate a build failure
(https://github.com/golang/go/issues/74462)
---
 pkgs/by-name/pi/pinecone/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pinecone/package.nix b/pkgs/by-name/pi/pinecone/package.nix
index ad8933af0b9a..3fb208264da5 100644
--- a/pkgs/by-name/pi/pinecone/package.nix
+++ b/pkgs/by-name/pi/pinecone/package.nix
@@ -1,18 +1,18 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
 }:
 
-buildGoModule {
+buildGo124Module {
   pname = "pinecone";
-  version = "0.11.0-unstable-2023-08-10";
+  version = "0.11.0-unstable-2025-03-04";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "pinecone";
-    rev = "ea4c33717fd74ef7d6f49490625a0fa10e3f5bbc";
-    hash = "sha256-q4EFWXSkQJ2n+xAWuBxdP7nrtv3eFql9LoavWo10dfs=";
+    rev = "b35aec69f59eb9bb8bd5a8c6be30fc276d3cce96";
+    hash = "sha256-0jqvWdFjN4Kzhkv4Oe1obsKGW0i/MGEMX3ZhcxpsdxA=";
   };
 
   vendorHash = "sha256-+P10K7G0UwkbCGEi6sYTQSqO7LzIf/xmaHIr7v110Ao=";
