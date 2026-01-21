From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdmtx: add dev & man output
Date: Wed, 21 Jan 2026 11:33:10 +0000
Message-ID: <482256.patch.ee7463baec18@nixpkgs.nixlore.dev>
In-Reply-To: <482256@nixpkgs.nixlore.dev>
References: <482256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482256/commits/ee7463baec18c01b48fd7f2772812757cc4698d5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdmtx/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libdmtx/package.nix b/pkgs/by-name/li/libdmtx/package.nix
index 62d1c3e05b44..56d21de31eb5 100644
--- a/pkgs/by-name/li/libdmtx/package.nix
+++ b/pkgs/by-name/li/libdmtx/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
   meta = {
     description = "Open source software for reading and writing Data Matrix barcodes";
     homepage = "https://github.com/dmtx/libdmtx";
