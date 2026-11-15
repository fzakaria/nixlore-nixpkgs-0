From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] velocitty: 1.0.7 -> 1.0.8
Date: Sun, 15 Nov 2026 00:53:09 +0000
Message-ID: <588414.patch.c22aaaa46430@nixpkgs.nixlore.dev>
In-Reply-To: <588414@nixpkgs.nixlore.dev>
References: <588414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588414/commits/c22aaaa46430c74260e93e08935cb41672e87198
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/velocitty/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/velocitty/package.nix b/pkgs/by-name/ve/velocitty/package.nix
index 32c5a2b19904..9d6ef0ab96de 100644
--- a/pkgs/by-name/ve/velocitty/package.nix
+++ b/pkgs/by-name/ve/velocitty/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "velocitty";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "velocitty";
     tag = finalAttrs.version;
-    hash = "sha256-s5i8RbZx4A+hXPj2aFZIeAqruja70/mXSqVZOQhMhaQ=";
+    hash = "sha256-kn/X4uFcpeXHHJdsZzQG3i3EppLZvpnd2CJjn+hWQ/w=";
   };
 
   strictDeps = true;
