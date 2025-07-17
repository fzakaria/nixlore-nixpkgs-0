From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lychee: re-enable some tests
Date: Thu, 17 Jul 2025 15:02:19 +0000
Message-ID: <426124.patch.2bdeaaf1c407@nixpkgs.nixlore.dev>
In-Reply-To: <426124@nixpkgs.nixlore.dev>
References: <426124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426124/commits/2bdeaaf1c407e3742a736f733ea9c6a7c6ceb7d7
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as discussed in https://github.com/NixOS/nixpkgs/pull/423986#discussion_r2213305197

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ly/lychee/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
index 38c0ac3e7f47..a2b54b4155a0 100644
--- a/pkgs/by-name/ly/lychee/package.nix
+++ b/pkgs/by-name/ly/lychee/package.nix
@@ -36,8 +36,7 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     #  Network errors for all of these tests
     # "error reading DNS system conf: No such file or directory (os error 2)" } }
-    "--skip=archive::wayback::tests::wayback_suggestion"
-    "--skip=archive::wayback::tests::wayback_suggestion_unknown_url"
+    "--skip=archive::wayback::tests::wayback_suggestion_real_unknown"
     "--skip=archive::wayback::tests::wayback_api_no_breaking_changes"
     "--skip=cli::test_dont_dump_data_uris_by_default"
     "--skip=cli::test_dump_data_uris_in_verbose_mode"
