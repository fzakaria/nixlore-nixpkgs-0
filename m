From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pesde: 0.7.3 -> 0.7.4, adopt
Date: Wed, 09 Sep 2026 19:31:42 +0000
Message-ID: <561707.patch.480b01709629@nixpkgs.nixlore.dev>
In-Reply-To: <561707@nixpkgs.nixlore.dev>
References: <561707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561707/commits/480b017096295f907343b78ae9a7fa042a8d2a3c
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pesde/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
index 8a40ec39b732..406be6767935 100644
--- a/pkgs/by-name/pe/pesde/package.nix
+++ b/pkgs/by-name/pe/pesde/package.nix
@@ -9,17 +9,17 @@
 
 rustPlatform.buildRustPackage {
   pname = "pesde";
-  version = "0.7.3";
+  version = "0.7.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pesde-pkg";
     repo = "pesde";
-    rev = "e57b4c2db9eaf295c8af998212f427ea039ed46e";
-    hash = "sha256-+8SneWw3UQwXg1IV1zn0OM1ySAJpcvMqyoQd7eYAarE=";
+    rev = "611c484ed26aa6a7151d5f2c85e5048012eefdac";
+    hash = "sha256-4SF+k14QQGrkrJ0qYGY1khjQmm9gA6aLQjv5bAIe9gY=";
   };
 
-  cargoHash = "sha256-1k7bmH4ocF9JK15C7YonCmwDKVh639Nropuzm62roDA=";
+  cargoHash = "sha256-/jQmlkgWY6tqenwi/ceavGkz8BPwvx+DCzBjKA0w5ZU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
@@ -32,7 +32,10 @@ rustPlatform.buildRustPackage {
     description = "Package manager for the Luau programming language, supporting multiple runtimes including Roblox and Lune.";
     homepage = "https://github.com/pesde-pkg/pesde";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ vokinn ];
+    maintainers = with lib.maintainers; [
+      daimond113
+      vokinn
+    ];
     mainProgram = "pesde";
   };
 }
