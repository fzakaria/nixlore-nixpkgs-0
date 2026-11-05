From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: 0.47.0 -> 0.47.1
Date: Thu, 05 Nov 2026 05:37:48 +0000
Message-ID: <583476.patch.67d4dc41cc54@nixpkgs.nixlore.dev>
In-Reply-To: <583476@nixpkgs.nixlore.dev>
References: <583476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583476/commits/67d4dc41cc54d37ae8d35d464972a9bc921cd682
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jj-vcs/jj/releases/tag/v0.47.1
Diff: https://github.com/jj-vcs/jj/compare/v0.47.0...v0.47.1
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
