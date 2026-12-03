From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jujutsu: 0.47.1 -> 0.48.0
Date: Thu, 03 Dec 2026 19:29:52 +0000
Message-ID: <597182.patch.edf9029ce24a@nixpkgs.nixlore.dev>
In-Reply-To: <597182@nixpkgs.nixlore.dev>
References: <597182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597182/commits/edf9029ce24aa78e2b09807052ae4de7071b1259
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jj-vcs/jj/releases/tag/v0.48.0
Diff: https://github.com/jj-vcs/jj/compare/v0.47.1...v0.48.0
---
 pkgs/by-name/ju/jujutsu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 3a752f0e9b03..12fc3a2c5eaa 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jujutsu";
-  version = "0.47.1";
+  version = "0.48.0";
   outputs = [
     "out"
     "doc"
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jj-vcs";
     repo = "jj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vyV2QpOlCnr8WUijJYYx7oVhMhEy+jRJxXe9rRBlowA=";
+    hash = "sha256-87Q+cDsedihfSwLeRjPeAdVTvgU74BmBrgiZ73NjAKs=";
   };
 
-  cargoHash = "sha256-1lJwKpI1NE3Q7RgEgWkdITHj7nt4WRLk9fC5yWndJKs=";
+  cargoHash = "sha256-jjxp+fV/UfpZ/m8cJQPA4dH+sB8BQDjJJbjmUIq5w6U=";
 
   nativeBuildInputs = [
     installShellFiles
