From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-continuwuity_latest: 26.9.1 -> 26.9.3
Date: Tue, 10 Nov 2026 20:20:52 +0000
Message-ID: <586364.patch.ff70075d355e@nixpkgs.nixlore.dev>
In-Reply-To: <586364@nixpkgs.nixlore.dev>
References: <586364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586364/commits/ff70075d355e3218521ce783f4bf00d15ddba74a
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://forgejo.ellis.link/continuwuation/continuwuity/releases/tag/v26.9.3
Changelog: https://forgejo.ellis.link/continuwuation/continuwuity/src/commit/v26.9.3/CHANGELOG.md
Diff: https://forgejo.ellis.link/continuwuation/continuwuity/compare/v26.9.1...v26.9.3

Not-cherry-picked-because: package not in unstable
---
 pkgs/by-name/ma/matrix-continuwuity_latest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
index 7e599477499d..a03212948f84 100644
--- a/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
+++ b/pkgs/by-name/ma/matrix-continuwuity_latest/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-continuwuity";
-  version = "26.9.1";
+  version = "26.9.3";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
