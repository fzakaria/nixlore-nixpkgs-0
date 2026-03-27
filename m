From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phylophlan: 3.1.1 -> 3.2.1
Date: Fri, 27 Mar 2026 10:50:13 +0000
Message-ID: <504016.patch.b386fc280a95@nixpkgs.nixlore.dev>
In-Reply-To: <504016@nixpkgs.nixlore.dev>
References: <504016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504016/commits/b386fc280a9517c4532d8563ed8afb3b6ffcc3a2
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phylophlan/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/phylophlan/package.nix b/pkgs/by-name/ph/phylophlan/package.nix
index e5670ec6ef85..78b307e46972 100644
--- a/pkgs/by-name/ph/phylophlan/package.nix
+++ b/pkgs/by-name/ph/phylophlan/package.nix
@@ -11,14 +11,14 @@
 let
   finalAttrs = {
     pname = "phylophlan";
-    version = "3.1.1";
+    version = "3.2.1";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "biobakery";
       repo = "phylophlan";
       tag = finalAttrs.version;
-      hash = "sha256-KlWKt2tH2lQBh/eQ2Hbcu2gXHEFfmFEc6LrybluxINc=";
+      hash = "sha256-rPTEdu0W3LD27tDIWCOQ3K+RJuj97I9aEeYFdM77jOs=";
     };
 
     build-system = with python3Packages; [ setuptools ];
@@ -35,6 +35,8 @@ let
       seaborn
       distutils
       requests
+      scipy
+      tqdm
     ];
 
     # Minimum needed external tools
