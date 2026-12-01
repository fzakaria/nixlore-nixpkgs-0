From: "afsc19" <71138696+afsc19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifast: 0.17.2 -> 0.17.3
Date: Tue, 01 Dec 2026 16:58:45 +0000
Message-ID: <596178.patch.fdee0d7caba4@nixpkgs.nixlore.dev>
In-Reply-To: <596178@nixpkgs.nixlore.dev>
References: <596178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596178/commits/fdee0d7caba47b1845367e54a71f0a22e9a68890
X-GitHub-Login: afsc19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/crmne/spotifast/compare/v0.17.2...v0.17.3

Changelog: https://github.com/crmne/spotifast/releases/tag/v0.17.3
---
 pkgs/by-name/sp/spotifast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
index ef063a83828b..e9f41ef81648 100644
--- a/pkgs/by-name/sp/spotifast/package.nix
+++ b/pkgs/by-name/sp/spotifast/package.nix
@@ -40,7 +40,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spotifast";
-  version = "0.17.2";
+  version = "0.17.3";
 
   __structuredAttrs = true;
 
@@ -48,10 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "crmne";
     repo = "spotifast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ccMYbLHgoHYzb+ikQgfegheLNTB6t6Bx7o9VAoqlPCg=";
+    hash = "sha256-vWzI8anVhhBqjB9/djYZ4B3u2aB9XIqgNPz3TIYvzVI=";
   };
 
-  cargoHash = "sha256-2mPuPkJn+46rhbJzjnCK14otZne9BwgNxP1e5b8Z65k=";
+  cargoHash = "sha256-gOJarFseeOUxhwEE+Y2wqwhjX0BVmDrF5/R8epPJ6uQ=";
 
   # projectm-sys only searches lib, while CMake may otherwise install to lib64.
   postPatch = ''
