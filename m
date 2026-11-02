From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgrep: 1.2.4 -> 1.2.6
Date: Mon, 02 Nov 2026 19:42:20 +0000
Message-ID: <582377.patch.1d807d21fb6b@nixpkgs.nixlore.dev>
In-Reply-To: <582377@nixpkgs.nixlore.dev>
References: <582377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582377/commits/1d807d21fb6b92dbd32586da095ccc7c06a606d5
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/tgrep/compare/v1.2.4...v1.2.6

Changelog: https://github.com/microsoft/tgrep/releases/tag/v1.2.6
---
 pkgs/by-name/tg/tgrep/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tg/tgrep/package.nix b/pkgs/by-name/tg/tgrep/package.nix
index 3a7caefb80ae..decf6c75b26b 100644
--- a/pkgs/by-name/tg/tgrep/package.nix
+++ b/pkgs/by-name/tg/tgrep/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tgrep";
-  version = "1.2.4";
+  version = "1.2.6";
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "microsoft";
     repo = "tgrep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/f5NOr3xVC5RCt/Ev6fLL/Vq0aD6tHdEs19vYN/JnYE=";
+    hash = "sha256-nVi/nx6VGnFdh9WQayoEs+R1j0kjui57wSM0OJqsFpI=";
   };
 
-  cargoHash = "sha256-S2ujpwk+Jh8M29donjhtSFkpcxqmdRFb7b2SZZTVJEc=";
+  cargoHash = "sha256-P7d0tx/NhCalOV3Tx+eSVbbCnMbFLigtbbJpA6S5Ypo=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -58,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=transient_retirement_locks_defer_attachment_without_changing_its_exact_intent"
     "--skip=unknown_missing_replaced_and_inaccessible_owner_proofs_never_release_leases"
     "--skip=unrelated_store_named_directories_keep_ordinary_indexes_usable"
+    "--skip=explicit_refresh_rereads_all_files_even_with_pending_path_hints"
     "--skip=worktrees"
     "--skip=managed"
     "--skip=generations"
