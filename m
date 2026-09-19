From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] spade: change upstream to codeberg
Date: Sat, 19 Sep 2026 13:00:17 +0000
Message-ID: <564912.patch.5b1d761c66c0@nixpkgs.nixlore.dev>
In-Reply-To: <564912@nixpkgs.nixlore.dev>
References: <564912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564912/commits/5b1d761c66c084097abdaf1077f9e035ce3b9827
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spade/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 118f0f6d770c..f788ab848ecb 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitLab,
+  fetchFromCodeberg,
   stdenv,
   _experimental-update-script-combinators,
   nix-update-script,
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
   pname = "spade";
   version = "0.20.0";
 
-  src = fetchFromGitLab {
+  src = fetchFromCodeberg {
     owner = "spade-lang";
     repo = "spade";
     rev = "v${version}";
@@ -75,8 +75,8 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Better hardware description language";
-    homepage = "https://gitlab.com/spade-lang/spade";
-    changelog = "https://gitlab.com/spade-lang/spade/-/blob/${src.rev}/CHANGELOG.md";
+    homepage = "https://codeberg/spade-lang/spade";
+    changelog = "https://codeberg.org/spade-lang/spade/src/branch/main/CHANGELOG.md";
     # compiler is eupl12, spade-lang stdlib is both asl20 and mit
     license = with lib.licenses; [
       eupl12
