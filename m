From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpm: split dev, info & man outputs
Date: Thu, 22 Jan 2026 13:49:15 +0000
Message-ID: <482686.patch.db2534c00654@nixpkgs.nixlore.dev>
In-Reply-To: <482686@nixpkgs.nixlore.dev>
References: <482686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482686/commits/db2534c00654e66ee4e41b09acf2d57cd2ee763a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gp/gpm/package.nix b/pkgs/by-name/gp/gpm/package.nix
index 6da949bbd575..359b1eb48477 100644
--- a/pkgs/by-name/gp/gpm/package.nix
+++ b/pkgs/by-name/gp/gpm/package.nix
@@ -69,6 +69,13 @@ stdenv.mkDerivation {
     "CFLAGS=-std=gnu17"
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "info"
+    "man"
+  ];
+
   enableParallelBuilding = true;
 
   # Provide libgpm.so for compatibility
