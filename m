From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams-for-linux: 2.33.1 -> 2.34.0
Date: Tue, 08 Dec 2026 08:28:05 +0000
Message-ID: <599118.patch.d38eb419ced1@nixpkgs.nixlore.dev>
In-Reply-To: <599118@nixpkgs.nixlore.dev>
References: <599118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599118/commits/d38eb419ced1005125d8e511f764e404c17d7904
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teams-for-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 8e149f30c269..655b4c849815 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -19,16 +19,16 @@ let
 in
 buildNpmPackage rec {
   pname = "teams-for-linux";
-  version = "2.33.1";
+  version = "2.34.0";
 
   src = fetchFromGitHub {
     owner = "IsmaelMartinez";
     repo = "teams-for-linux";
     tag = "v${version}";
-    hash = "sha256-q2zEh2wjWtAiIz2H0R3AZ2fWxdT+CIHaHGAd3s9GvcY=";
+    hash = "sha256-TMFF2KjgLEA1BL8u2xfZiZZa/RwRZCoueDmK73wx1co=";
   };
 
-  npmDepsHash = "sha256-WoHX7j6ef9zq+fQoOZb/BP/30FNRqvFbn9ZR/oAPe/A=";
+  npmDepsHash = "sha256-53EDFNBzQwrxHzLzRgxeTpGMDIci7l3nWh8snB7ESLI=";
 
   nativeBuildInputs = [
     makeWrapper
