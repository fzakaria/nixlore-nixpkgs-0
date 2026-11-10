From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity: 26.9.1 -> 26.9.3
Date: Tue, 10 Nov 2026 20:17:32 +0000
Message-ID: <586362.patch.413e17b9024b@nixpkgs.nixlore.dev>
In-Reply-To: <586362@nixpkgs.nixlore.dev>
References: <586362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586362/commits/413e17b9024b3a8ab385042fbe291357697cb154
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://forgejo.ellis.link/continuwuation/continuwuity/releases/tag/v26.9.3
Changelog: https://forgejo.ellis.link/continuwuation/continuwuity/src/commit/v26.9.3/CHANGELOG.md
Diff: https://forgejo.ellis.link/continuwuation/continuwuity/compare/v26.9.1...v26.9.3
---
 pkgs/by-name/ma/matrix-continuwuity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
index b0be56c3d776..99ddf3bd1e4a 100644
--- a/pkgs/by-name/ma/matrix-continuwuity/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity/package.nix
@@ -17,17 +17,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.9.1";
+  version = "26.9.3";
 
   src = fetchFromGitea {
     domain = "forgejo.ellis.link";
     owner = "continuwuation";
     repo = "continuwuity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z9iOdSjTvv+kDJaoAyKTzrY0ge2KM90H4tM8ir52RMQ=";
+    hash = "sha256-RUZwpdLk7eLtaLoOaoBr5pD3RxG2ifSu8mZWGrs97II=";
   };
 
-  cargoHash = "sha256-dbTrgE0+OzHhD3rjQciZfRIBivvZa0YZyKpTP8XOzZI=";
+  cargoHash = "sha256-sf9nAFlx+W+4uyjGT76qE/qdxpyoIVlc7pY/Pa+c4JU=";
 
   nativeBuildInputs = [
     pkg-config
