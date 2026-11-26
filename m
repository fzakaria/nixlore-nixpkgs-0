From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocitty: 1.0.8 -> 1.1.1
Date: Thu, 26 Nov 2026 16:06:12 +0000
Message-ID: <593705.patch.0f4e7de7e607@nixpkgs.nixlore.dev>
In-Reply-To: <593705@nixpkgs.nixlore.dev>
References: <593705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593705/commits/0f4e7de7e60774774e2ab2d87fa5d66ab92d6f25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocitty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/velocitty/package.nix b/pkgs/by-name/ve/velocitty/package.nix
index 9d6ef0ab96de..c85511c70e51 100644
--- a/pkgs/by-name/ve/velocitty/package.nix
+++ b/pkgs/by-name/ve/velocitty/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocitty";
-  version = "1.0.8";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "velocitty";
     tag = finalAttrs.version;
-    hash = "sha256-kn/X4uFcpeXHHJdsZzQG3i3EppLZvpnd2CJjn+hWQ/w=";
+    hash = "sha256-Uj7tLBpspbnjQukXlkg0CqZOcCeCkc2/K1g6j7dSeqY=";
   };
 
   strictDeps = true;
