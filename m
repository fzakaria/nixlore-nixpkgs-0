From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xload: 1.2.0 -> 1.2.1
Date: Sat, 25 Jul 2026 09:35:46 +0000
Message-ID: <545552.patch.2cfe875a3b3b@nixpkgs.nixlore.dev>
In-Reply-To: <545552@nixpkgs.nixlore.dev>
References: <545552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545552/commits/2cfe875a3b3b7a85e7edb8ddff3d891d7f4e0ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xload/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xload/package.nix b/pkgs/by-name/xl/xload/package.nix
index f57b1f5bef3d..8798b0c0a259 100644
--- a/pkgs/by-name/xl/xload/package.nix
+++ b/pkgs/by-name/xl/xload/package.nix
@@ -15,7 +15,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xload";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "app";
     repo = "xload";
     tag = "xload-${finalAttrs.version}";
-    hash = "sha256-Mm09uKP+LUW0xGrwcJth/XCUqJ1RDEspbYpL92vOdk4=";
+    hash = "sha256-EORv0LHqFJLRfzNkZrJ0dlvrRDmBsmmZc5F8NRLQDCw=";
   };
 
   strictDeps = true;
