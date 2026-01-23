From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jfsutils: split man, dev & lib outputs
Date: Fri, 23 Jan 2026 10:37:46 +0000
Message-ID: <483024.patch.40fcba166b86@nixpkgs.nixlore.dev>
In-Reply-To: <483024@nixpkgs.nixlore.dev>
References: <483024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483024/commits/40fcba166b86e983792d00e3dc1ecc6420c96230
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfsutils/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/jf/jfsutils/package.nix b/pkgs/by-name/jf/jfsutils/package.nix
index eb99ea73ebb7..fdd82a8f0ed3 100644
--- a/pkgs/by-name/jf/jfsutils/package.nix
+++ b/pkgs/by-name/jf/jfsutils/package.nix
@@ -50,6 +50,13 @@ stdenv.mkDerivation rec {
     install -Dm644 ./libfs/libfs.a -t ''${!outputLib}/lib
   '';
 
+  outputs = [
+    "out"
+    "man"
+    "dev"
+    "lib"
+  ];
+
   meta = {
     description = "IBM JFS utilities";
     homepage = "https://jfs.sourceforge.net";
