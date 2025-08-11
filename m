From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signalbackup-tools: 20250801 -> 20250811
Date: Mon, 11 Aug 2025 17:35:45 +0000
Message-ID: <432879.patch.a73d163475df@nixpkgs.nixlore.dev>
In-Reply-To: <432879@nixpkgs.nixlore.dev>
References: <432879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432879/commits/a73d163475dfc124834408e4da905edaae0c1d57
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bepaald/signalbackup-tools/compare/20250801...20250811
---
 pkgs/by-name/si/signalbackup-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signalbackup-tools/package.nix b/pkgs/by-name/si/signalbackup-tools/package.nix
index f53ad07c989f..4c3355deab24 100644
--- a/pkgs/by-name/si/signalbackup-tools/package.nix
+++ b/pkgs/by-name/si/signalbackup-tools/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "signalbackup-tools";
-  version = "20250801";
+  version = "20250811";
 
   src = fetchFromGitHub {
     owner = "bepaald";
     repo = "signalbackup-tools";
     tag = version;
-    hash = "sha256-1iQi7DHHmKttibvO6naDExkp+Yk5iNY6ekG+QZE4nqI=";
+    hash = "sha256-BfakwLgKF6yHbf7duxvs5z01CVRya+34758CN8AuOMc=";
   };
 
   nativeBuildInputs = [
