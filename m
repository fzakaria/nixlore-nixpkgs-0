From: "Quentin Smith" <quentin@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openafs: CellServDB 2023-10-31 -> 2025-08-16
Date: Mon, 13 Apr 2026 20:44:55 +0000
Message-ID: <509724.patch.cb2562865aff@nixpkgs.nixlore.dev>
In-Reply-To: <509724@nixpkgs.nixlore.dev>
References: <509724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509724/commits/cb2562865aff955ace644cb965f657a35ebd07ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c51958d617b1aa95a79b95ea7de3676203eb479c)
---
 pkgs/servers/openafs/cellservdb.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/openafs/cellservdb.nix b/pkgs/servers/openafs/cellservdb.nix
index 165a7e76d5c5..96956e1d2444 100644
--- a/pkgs/servers/openafs/cellservdb.nix
+++ b/pkgs/servers/openafs/cellservdb.nix
@@ -3,13 +3,13 @@
   lib,
 }:
 let
-  version = "2023-10-31";
+  version = "2025-08-16";
 in
 fetchurl {
   pname = "cellservdb";
   inherit version;
-  url = "http://dl.central.org/dl/cellservdb/CellServDB.${version}";
-  hash = "sha256-fuVHhTJI5FNwObBkAoTMZvZwVY4YEMTJX8fLpOVkQsU=";
+  url = "https://grand.central.org/dl/cellservdb/CellServDB.${version}";
+  hash = "sha256-Rb6DBb9to7x5ya2ywx+wTls2c9GQmV0v5z9rmZ78dDs=";
 
   meta = {
     description = "GRAND.CENTRAL.ORG Public CellServDB";
