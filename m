From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swim: change upstream to codeberg
Date: Sat, 19 Sep 2026 13:00:18 +0000
Message-ID: <564912.patch.cf4b7d9fab18@nixpkgs.nixlore.dev>
In-Reply-To: <564912@nixpkgs.nixlore.dev>
References: <564912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564912/commits/cf4b7d9fab18ea84079206d8ab4fb28994d06943
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swim/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/swim/package.nix b/pkgs/by-name/sw/swim/package.nix
index 16a016956bb5..1d8e5b61fa44 100644
--- a/pkgs/by-name/sw/swim/package.nix
+++ b/pkgs/by-name/sw/swim/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitLab,
+  fetchFromCodeberg,
   pkg-config,
   openssl,
   spade,
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
   pname = "swim";
   version = "0.20.0";
 
-  src = fetchFromGitLab {
+  src = fetchFromCodeberg {
     owner = "spade-lang";
     repo = "swim";
     rev = "v${version}";
@@ -48,8 +48,8 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Build tool for spade";
-    homepage = "https://gitlab.com/spade-lang/swim";
-    changelog = "https://gitlab.com/spade-lang/swim/-/blob/${src.rev}/CHANGELOG.md";
+    homepage = "https://codeberg.com/spade-lang/swim";
+    changelog = "https://codeberg.org/spade-lang/swim/src/branch/main/CHANGELOG.md";
     license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [ pbsds ];
     mainProgram = "swim";
