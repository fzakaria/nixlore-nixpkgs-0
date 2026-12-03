From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] openafs: Add myself as maintainer
Date: Thu, 03 Dec 2026 21:05:29 +0000
Message-ID: <597211.patch.b1d3aa011422@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/b1d3aa011422aa9857759231eef87b5c2ed46ca2
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/op/openafs/cellservdb.nix | 1 +
 pkgs/by-name/op/openafs/package.nix    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openafs/cellservdb.nix b/pkgs/by-name/op/openafs/cellservdb.nix
index 96956e1d2444..38798b3b4f74 100644
--- a/pkgs/by-name/op/openafs/cellservdb.nix
+++ b/pkgs/by-name/op/openafs/cellservdb.nix
@@ -15,6 +15,7 @@ fetchurl {
     description = "GRAND.CENTRAL.ORG Public CellServDB";
     homepage = "https://grand.central.org/csdb.html";
     maintainers = [
+      lib.maintainers.andersk
       lib.maintainers.quentin
     ];
     # As a database, CellServDB is not copywritten.
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index 287a78cbad5f..bcd1f7f86536 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -153,6 +153,7 @@ stdenv.mkDerivation {
     license = lib.licenses.ipl10;
     platforms = lib.platforms.linux;
     maintainers = [
+      lib.maintainers.andersk
       lib.maintainers.spacefrogg
     ];
   };
