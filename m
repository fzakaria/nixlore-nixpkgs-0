From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-galera: 26.4.23 -> 26.4.24
Date: Tue, 07 Oct 2025 06:51:06 +0000
Message-ID: <449381.patch.8a34d860efe6@nixpkgs.nixlore.dev>
In-Reply-To: <449381@nixpkgs.nixlore.dev>
References: <449381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449381/commits/8a34d860efe68cc20a361d8377bfae22e7ea63ab
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://releases.galeracluster.com/galera-4/release-notes-galera-26.4.24.txt
---
 pkgs/by-name/ma/mariadb-galera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mariadb-galera/package.nix b/pkgs/by-name/ma/mariadb-galera/package.nix
index 996a513b4919..adcfd704a9a5 100644
--- a/pkgs/by-name/ma/mariadb-galera/package.nix
+++ b/pkgs/by-name/ma/mariadb-galera/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mariadb-galera";
-  version = "26.4.23";
+  version = "26.4.24";
 
   src = fetchFromGitHub {
     owner = "codership";
     repo = "galera";
     tag = "release_${version}";
-    hash = "sha256-v7zwhXfW9K1wvV951Utt/rUbSIMiRZB1rWfeK1VJzN4=";
+    hash = "sha256-mpf+YY0m+UwvemdZt6SfRP9IJlq5IZtlOJMucADc1oM=";
     fetchSubmodules = true;
   };
 
