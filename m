From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] jujutsu: 0.46.0 -> 0.47.0
Date: Thu, 05 Nov 2026 08:13:27 +0000
Message-ID: <583510.patch.726950a3ee7b@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/726950a3ee7bb9893b9d1ca382cd963cac5da72d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jj-vcs/jj/releases/tag/v0.47.0
Diff: https://github.com/jj-vcs/jj/compare/v0.46.0...v0.47.0
---
 pkgs/by-name/ju/jujutsu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index e234ba8d5370..91eaec6e213c 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jujutsu";
-  version = "0.46.0";
+  version = "0.47.0";
   outputs = [
     "out"
     "doc"
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jj-vcs";
     repo = "jj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5A443Cjlbu3+46F1Ynfu8FSOOy1yjZSgFnCbg6dMzzk=";
+    hash = "sha256-Ggcah2btQD2Z8r34qOrlUFHQWU29TBszrNMYfWiiSq4=";
   };
 
-  cargoHash = "sha256-ugqvdijwIUrvq0gEQSzAxqSnF6Ui3qBmMvk1L2TXWEE=";
+  cargoHash = "sha256-pVa1BESjxL9hTq+wI7wJkKyXTxw8GTYekavaxF6suMA=";
 
   nativeBuildInputs = [
     installShellFiles
