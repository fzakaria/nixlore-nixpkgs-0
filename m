From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailspin: 5.5.0 -> 6.0.0
Date: Tue, 07 Apr 2026 04:48:49 +0000
Message-ID: <507482.patch.bc80cfd7800e@nixpkgs.nixlore.dev>
In-Reply-To: <507482@nixpkgs.nixlore.dev>
References: <507482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507482/commits/bc80cfd7800e47aae8b64ce6ee45c094f82202e5
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bensadeh/tailspin/compare/5.5.0...6.0.0
Changelog: https://github.com/bensadeh/tailspin/blob/6.0.0/CHANGELOG.md
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ta/tailspin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
index 40eee21c2f35..7aaa3c536602 100644
--- a/pkgs/by-name/ta/tailspin/package.nix
+++ b/pkgs/by-name/ta/tailspin/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tailspin";
-  version = "5.5.0";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "bensadeh";
     repo = "tailspin";
     tag = finalAttrs.version;
-    hash = "sha256-coatx8Ud6iLnXvr+/X9hUEe3+0j9jnP5N3+aHQ+eWV8=";
+    hash = "sha256-4svEASZKztuqlwrfOWRdwzU8uf95pf0AEOlzchMX5Xw=";
   };
 
-  cargoHash = "sha256-7N/vkhytkDF2ef0T6RJv8YzCpjzi+hjg061Uz9dyEM0=";
+  cargoHash = "sha256-g1COvkUdbBzD2ESucLWY7ogzI9yKzHU0GWW8+JdINAo=";
 
   postPatch = ''
     substituteInPlace tests/utils.rs --replace-fail \
