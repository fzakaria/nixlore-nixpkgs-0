From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-desktop: 2025.8.0 -> 2025.8.1
Date: Mon, 25 Aug 2025 20:19:59 +0000
Message-ID: <436873.patch.72be82be05ca@nixpkgs.nixlore.dev>
In-Reply-To: <436873@nixpkgs.nixlore.dev>
References: <436873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436873/commits/72be82be05ca64b49923bbc193a457f358b26353
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/desktop-v2025.8.0...desktop-v2025.8.1

Changelog: https://github.com/bitwarden/clients/releases/tag/desktop-v2025.8.1
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 18e08c311d00..6e2adf2e27cf 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -34,13 +34,13 @@ let
 in
 buildNpmPackage' rec {
   pname = "bitwarden-desktop";
-  version = "2025.8.0";
+  version = "2025.8.1";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     rev = "desktop-v${version}";
-    hash = "sha256-hW5Lgb0iLdOzch98EOemc8Uk6gWJIFhaMZfgxn1N5vI=";
+    hash = "sha256-8meYZIJQFD2CAfB8DwFrcqkMx2lj2ZRZ7Vsaen+fXb4=";
   };
 
   patches = [
@@ -83,7 +83,7 @@ buildNpmPackage' rec {
     "--ignore-scripts"
   ];
   npmWorkspace = "apps/desktop";
-  npmDepsHash = "sha256-wi7ZDgGKXrtueLob5OVNKCpnzC00UW9zo8KwuoyL1Bo=";
+  npmDepsHash = "sha256-LMUbwrJNW1f9PaxZIY/1QEextfHUizaTcEdPLRUFihM=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit
