From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thumper: 0.2.1 -> 0.2.2
Date: Mon, 23 Mar 2026 02:31:31 +0000
Message-ID: <502381.patch.336701bebc09@nixpkgs.nixlore.dev>
In-Reply-To: <502381@nixpkgs.nixlore.dev>
References: <502381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502381/commits/336701bebc096dffdecc2429ea08b62a55e90f76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thumper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/thumper/package.nix b/pkgs/by-name/th/thumper/package.nix
index 252c49388054..d28c4bdcdc06 100644
--- a/pkgs/by-name/th/thumper/package.nix
+++ b/pkgs/by-name/th/thumper/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "thumper";
-  version = "0.2.1";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "kaaveland";
     repo = "thumper";
     tag = "${finalAttrs.version}";
-    hash = "sha256-+W4dBtvqCobxeFa+Zux1/dYVQoO17SscYR8FoAS7KLM=";
+    hash = "sha256-6ZjtYS6CE1T7zdLPqILv8HUV8cyXWUGesW8MaYCGeyI=";
   };
 
-  cargoHash = "sha256-m8B0+w0BddK8wQgaFfVUUPYdSDvqfs++A0a0WTIF5Qo=";
+  cargoHash = "sha256-H7QV0704bcD7dgkQot81gmtHFEtUccR25FmAK10pYaw=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
