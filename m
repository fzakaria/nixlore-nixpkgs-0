From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: 1.5.334 -> 1.5.336
Date: Fri, 11 Dec 2026 11:12:36 +0000
Message-ID: <600732.patch.8c1be9e82959@nixpkgs.nixlore.dev>
In-Reply-To: <600732@nixpkgs.nixlore.dev>
References: <600732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600732/commits/8c1be9e8295914589e3023dfa859b7cea7d4a0fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
index 09acecfb3f97..79d1dfa8fcb3 100644
--- a/pkgs/by-name/ne/netgen-vlsi/package.nix
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netgen";
-  version = "1.5.334";
+  version = "1.5.336";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "netgen";
     tag = finalAttrs.version;
-    hash = "sha256-TA2RlLC1AHciZXn16r4RTwH8EDq7jlx5ZklcO6bWTF4=";
+    hash = "sha256-qcNrLn9+nGjQYxCNRYlO4X/5Kkfyadl6vXNhNn5ANrw=";
   };
 
   strictDeps = true;
