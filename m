From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] hpipm: 0-unstable-2024-07-30 -> 0.1.3-unstable-2025-09-25
Date: Sat, 20 Sep 2025 14:48:04 +0000
Message-ID: <444660.patch.53e209515d73@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660/commits/53e209515d738fca06d1a53001026a3a7c245a11
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for CMake v4

Co-authored-by: Grimmauld <soeren@benjos.de>
---
 pkgs/by-name/hp/hpipm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hp/hpipm/package.nix b/pkgs/by-name/hp/hpipm/package.nix
index 534697dd1983..ad220cdb2b50 100644
--- a/pkgs/by-name/hp/hpipm/package.nix
+++ b/pkgs/by-name/hp/hpipm/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "hpipm";
   #version = "0.1.3";  not building, use master instead
-  version = "0-unstable-2024-07-30";
+  version = "0.1.3-unstable-2025-09-25";
 
   src = fetchFromGitHub {
     owner = "giaf";
     repo = "hpipm";
-    rev = "3ab7d6059d9d7da31ec9ff6a8ca84fd8ec5ab5e2";
-    hash = "sha256-TRNHjW2/YDfGJHTG9sy2nmHyk6+HlBGIabPm87TETE8=";
+    rev = "8f3a2d00f6d1bd7101fb651391fba79377915288";
+    hash = "sha256-XtnUs1RiB7zJOv7zdRzB31hnxDYaiH+Q4SLyE6/kuEg=";
   };
 
   nativeBuildInputs = [ cmake ];
