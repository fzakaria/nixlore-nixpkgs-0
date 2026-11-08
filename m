From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdl: 2.8 -> 2.9.1
Date: Sun, 08 Nov 2026 07:55:33 +0000
Message-ID: <584853.patch.50149f6e9b74@nixpkgs.nixlore.dev>
In-Reply-To: <584853@nixpkgs.nixlore.dev>
References: <584853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584853/commits/50149f6e9b74451b9a1ebf3da815ed7df5f6aa24
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdl/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index d13940720d1f..9f2d75e68fcd 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdl";
-  version = "2.8";
+  version = "2.9.1";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linux-msm";
     repo = "qdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ysL9tO1GKvzphxezMspGMW8kkUNGHHspA1YU+v5HA/A=";
+    hash = "sha256-0ZlvD81tP+IvfWFGut5f257hgIs9PDdis9gE3QMwGMo=";
   };
 
   nativeBuildInputs = [
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "--prefix=${placeholder "out"}"
     "-DVERSION=${finalAttrs.version}"
+    "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"
   ];
 
   enableParallelBuilding = true;
