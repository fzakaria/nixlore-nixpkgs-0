From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: 0.47.0 -> 0.47.1
Date: Thu, 05 Nov 2026 09:02:12 +0000
Message-ID: <583529.patch.3becb8ab5af1@nixpkgs.nixlore.dev>
In-Reply-To: <583529@nixpkgs.nixlore.dev>
References: <583529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583529/commits/3becb8ab5af12344c3b0cfb93314f99eaf430213
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jj-vcs/jj/compare/v0.47.0...v0.47.1
Changelog: https://github.com/jj-vcs/jj/blob/v0.47.1/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ju/jujutsu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 91eaec6e213c..3bdb5424dbfc 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jujutsu";
-  version = "0.47.0";
+  version = "0.47.1";
   outputs = [
     "out"
     "doc"
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jj-vcs";
     repo = "jj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ggcah2btQD2Z8r34qOrlUFHQWU29TBszrNMYfWiiSq4=";
+    hash = "sha256-vyV2QpOlCnr8WUijJYYx7oVhMhEy+jRJxXe9rRBlowA=";
   };
 
-  cargoHash = "sha256-pVa1BESjxL9hTq+wI7wJkKyXTxw8GTYekavaxF6suMA=";
+  cargoHash = "sha256-1lJwKpI1NE3Q7RgEgWkdITHj7nt4WRLk9fC5yWndJKs=";
 
   nativeBuildInputs = [
     installShellFiles
