From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams-for-linux: 2.32.1 -> 2.33.1
Date: Sat, 28 Nov 2026 14:39:30 +0000
Message-ID: <594590.patch.114e9a965685@nixpkgs.nixlore.dev>
In-Reply-To: <594590@nixpkgs.nixlore.dev>
References: <594590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594590/commits/114e9a96568508346f10ea02c568aeee59949f7f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b79b367e9c4da647bd6c36020a997cef3ca64500)
---
 pkgs/by-name/te/teams-for-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 825862395eee..8e149f30c269 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -19,16 +19,16 @@ let
 in
 buildNpmPackage rec {
   pname = "teams-for-linux";
-  version = "2.32.1";
+  version = "2.33.1";
 
   src = fetchFromGitHub {
     owner = "IsmaelMartinez";
     repo = "teams-for-linux";
     tag = "v${version}";
-    hash = "sha256-9Fv17P8lObmD21f/1ddAHVEh6jWW80kq3O21HiHSq1Q=";
+    hash = "sha256-q2zEh2wjWtAiIz2H0R3AZ2fWxdT+CIHaHGAd3s9GvcY=";
   };
 
-  npmDepsHash = "sha256-sf6Yc4pgbXZQaEitEUb2i6x+ANWqoU7polPHIcBc29E=";
+  npmDepsHash = "sha256-WoHX7j6ef9zq+fQoOZb/BP/30FNRqvFbn9ZR/oAPe/A=";
 
   nativeBuildInputs = [
     makeWrapper
