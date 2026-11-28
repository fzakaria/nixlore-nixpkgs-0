From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pesde: 0.7.4 -> 0.7.6
Date: Sat, 28 Nov 2026 23:14:35 +0000
Message-ID: <594778.patch.679c80bb209f@nixpkgs.nixlore.dev>
In-Reply-To: <594778@nixpkgs.nixlore.dev>
References: <594778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594778/commits/679c80bb209fdf619f4d2cc368cbf3323fc2d3ef
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pesde/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pe/pesde/package.nix b/pkgs/by-name/pe/pesde/package.nix
index e4c6ba13d984..22618d7e8574 100644
--- a/pkgs/by-name/pe/pesde/package.nix
+++ b/pkgs/by-name/pe/pesde/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage {
   pname = "pesde";
-  version = "0.7.4";
+  version = "0.7.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pesde-pkg";
     repo = "pesde";
-    rev = "611c484ed26aa6a7151d5f2c85e5048012eefdac";
-    hash = "sha256-4SF+k14QQGrkrJ0qYGY1khjQmm9gA6aLQjv5bAIe9gY=";
+    rev = "889d673a76b310abd2cc2e3eaf8a1571caabeb8e";
+    hash = "sha256-qwCdoAP6axC+ZH4WXX+4xy0+9oHFY4Irbj9xzcnh2iw=";
   };
 
-  cargoHash = "sha256-/jQmlkgWY6tqenwi/ceavGkz8BPwvx+DCzBjKA0w5ZU=";
+  cargoHash = "sha256-ELIXmphp+7lvWQsuUz2iyxhjQs0N3gzepQ4H8g13xg0=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
