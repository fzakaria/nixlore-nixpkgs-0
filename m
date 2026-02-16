From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neo4j: 5.26.1 -> 5.26.21
Date: Mon, 16 Feb 2026 20:36:07 +0000
Message-ID: <491149.patch.9c0aa141fcc0@nixpkgs.nixlore.dev>
In-Reply-To: <491149@nixpkgs.nixlore.dev>
References: <491149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491149/commits/9c0aa141fcc04aaf15624870fc8cd114a608f082
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-1622
---
 pkgs/by-name/ne/neo4j/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neo4j/package.nix b/pkgs/by-name/ne/neo4j/package.nix
index 70a5017d9ee2..c9c25cb3f124 100644
--- a/pkgs/by-name/ne/neo4j/package.nix
+++ b/pkgs/by-name/ne/neo4j/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "neo4j";
-  version = "5.26.1";
+  version = "5.26.21";
 
   src = fetchurl {
     url = "https://neo4j.com/artifact.php?name=neo4j-community-${version}-unix.tar.gz";
-    hash = "sha256-RiCUpsUxUaMSz1a4ptNQ8rp99ffj0r4DPggt8RgSj7U=";
+    hash = "sha256-50eUOABJJBZ863B/liDuOdt9BocOnOANUlczUPNRjcQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
