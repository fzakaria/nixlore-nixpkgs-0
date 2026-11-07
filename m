From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-ganesha: 15.9 -> 15.10
Date: Sat, 07 Nov 2026 00:59:27 +0000
Message-ID: <584228.patch.5470e98d67e0@nixpkgs.nixlore.dev>
In-Reply-To: <584228@nixpkgs.nixlore.dev>
References: <584228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584228/commits/5470e98d67e0eaa6a5fcf38326660988b8c5b350
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 106e0c8d60b8..3e2784631a2b 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-ganesha";
-  version = "15.9"; # nixpkgs-update: no auto update
+  version = "15.10"; # nixpkgs-update: no auto update
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nfs-ganesha";
     repo = "nfs-ganesha";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-vyRKYsTidvn/ONwfIg5X1cAwOG76OozUSn4ouiGYGR4=";
+    hash = "sha256-tJ0wbLdDQrTd07StcPiTPOhwPCLWOSZdouF4MhOQqsw=";
     fetchSubmodules = true;
   };
 
