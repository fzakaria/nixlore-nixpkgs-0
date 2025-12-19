From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] sheldon: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:57 +0000
Message-ID: <472429.patch.6c1f63f260e6@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/6c1f63f260e6abe3c0452320e207e620822f25be
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sheldon/package.nix | 42 ++++++++++++++---------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/sh/sheldon/package.nix b/pkgs/by-name/sh/sheldon/package.nix
index 43af10bad1e3..3bda66ec4afb 100644
--- a/pkgs/by-name/sh/sheldon/package.nix
+++ b/pkgs/by-name/sh/sheldon/package.nix
@@ -35,27 +35,27 @@ rustPlatform.buildRustPackage rec {
 
   # Needs network connection
   checkFlags = [
-    "--skip lock::plugin::tests::external_plugin_lock_git_with_matches"
-    "--skip lock::plugin::tests::external_plugin_lock_git_with_matches_not_each"
-    "--skip lock::plugin::tests::external_plugin_lock_git_with_uses"
-    "--skip lock::plugin::tests::external_plugin_lock_remote"
-    "--skip lock::source::git::tests::git_checkout_resolve_branch"
-    "--skip lock::source::git::tests::git_checkout_resolve_rev"
-    "--skip lock::source::git::tests::git_checkout_resolve_tag"
-    "--skip lock::source::git::tests::lock_git_and_reinstall"
-    "--skip lock::source::git::tests::lock_git_https_with_checkout"
-    "--skip lock::source::local::tests::lock_local"
-    "--skip lock::source::remote::tests::lock_remote_and_reinstall"
-    "--skip lock::source::tests::lock_with_git"
-    "--skip lock::source::tests::lock_with_remote"
-    "--skip lock::tests::locked_config_clean"
-    "--skip directories_default"
-    "--skip directories_old"
-    "--skip directories_xdg_from_env"
-    "--skip lock_and_source_github"
-    "--skip lock_and_source_hooks"
-    "--skip lock_and_source_inline"
-    "--skip lock_and_source_profiles"
+    "--skip=lock::plugin::tests::external_plugin_lock_git_with_matches"
+    "--skip=lock::plugin::tests::external_plugin_lock_git_with_matches_not_each"
+    "--skip=lock::plugin::tests::external_plugin_lock_git_with_uses"
+    "--skip=lock::plugin::tests::external_plugin_lock_remote"
+    "--skip=lock::source::git::tests::git_checkout_resolve_branch"
+    "--skip=lock::source::git::tests::git_checkout_resolve_rev"
+    "--skip=lock::source::git::tests::git_checkout_resolve_tag"
+    "--skip=lock::source::git::tests::lock_git_and_reinstall"
+    "--skip=lock::source::git::tests::lock_git_https_with_checkout"
+    "--skip=lock::source::local::tests::lock_local"
+    "--skip=lock::source::remote::tests::lock_remote_and_reinstall"
+    "--skip=lock::source::tests::lock_with_git"
+    "--skip=lock::source::tests::lock_with_remote"
+    "--skip=lock::tests::locked_config_clean"
+    "--skip=directories_default"
+    "--skip=directories_old"
+    "--skip=directories_xdg_from_env"
+    "--skip=lock_and_source_github"
+    "--skip=lock_and_source_hooks"
+    "--skip=lock_and_source_inline"
+    "--skip=lock_and_source_profiles"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
