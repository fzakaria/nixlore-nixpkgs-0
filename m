From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-11-09 -> 0-unstable-2026-12-05
Date: Fri, 31 Jul 2026 22:23:02 +0000
Message-ID: <547913.patch.c7ee8197b998@nixpkgs.nixlore.dev>
In-Reply-To: <547913@nixpkgs.nixlore.dev>
References: <547913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547913/commits/c7ee8197b998974fb32e664ed9beff87ca040842
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index 0ed75a9da222..cf9f8cd4763f 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-12-05";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "02b9c9469069fa0c4f92acccb093a1c880532faf";
-    hash = "sha256-fxb+NOuqKQ2/asrrrGnxXCDo9rl8tizZoqzjDE6ios8=";
+    rev = "456598b3e6276f9756214fc5a9ae77528a3c0aa3";
+    hash = "sha256-ceHVumiP4PbSXCCQQAtzY+VlTlczhCeyK4Vdt1aCJCI=";
   };
 
-  cargoHash = "sha256-yUO4bPRMqyq7EQ6WGCEx/XPxVIpbxOdinS8RjGIjAdg=";
+  cargoHash = "sha256-y70QUPexK8vnObbVBZZoaWeQkzASXeKrGKg4y9//KCw=";
 
   cargoBuildFlags = [ "--workspace" ];
 
