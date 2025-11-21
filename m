From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] scipopt-zimpl: 362 -> 3.7.0
Date: Fri, 21 Nov 2025 18:30:59 +0000
Message-ID: <463827.patch.fb45db018795@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/fb45db018795ca4c961eb2caa3ad6181e880b66a
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-zimpl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-zimpl/package.nix b/pkgs/by-name/sc/scipopt-zimpl/package.nix
index cad84ed733e0..c6f6d92cb6ca 100644
--- a/pkgs/by-name/sc/scipopt-zimpl/package.nix
+++ b/pkgs/by-name/sc/scipopt-zimpl/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-zimpl";
-  version = "362";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "zimpl";
     tag = "v${version}";
-    hash = "sha256-juqAwzqBArsFXmz7L7RQaE78EhQdP5P51wQFlCoo7/o=";
+    hash = "sha256-ataepqBfdA7CgqPhbw+Xy7PC3VZTLcSrF2/xnFyx+YI=";
   };
 
   postPatch = ''
