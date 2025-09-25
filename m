From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nest-mpi: 3.8 -> 3.9
Date: Thu, 25 Sep 2025 14:03:38 +0000
Message-ID: <446045.patch.0866aa5eeee0@nixpkgs.nixlore.dev>
In-Reply-To: <446045@nixpkgs.nixlore.dev>
References: <446045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446045/commits/0866aa5eeee095843cb38e0c3ab0392dcb646839
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nest/package.nix b/pkgs/by-name/ne/nest/package.nix
index 827e0a2f417a..d30f94fd0ddd 100644
--- a/pkgs/by-name/ne/nest/package.nix
+++ b/pkgs/by-name/ne/nest/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nest";
-  version = "3.8";
+  version = "3.9";
 
   src = fetchFromGitHub {
     owner = "nest";
     repo = "nest-simulator";
     rev = "v${version}";
-    hash = "sha256-hysOe1ZZpCClVOGo0+UeCP7imAakXrZlnJ4V95zfiyA=";
+    hash = "sha256-4tGLRAsJLOHl9frdo35p/uoTiT2zfstx1e+fv5+ZBCs=";
   };
 
   postPatch = ''
