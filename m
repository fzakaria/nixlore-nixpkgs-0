From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: sha256 -> hash for fetchFromBitbucket
Date: Sun, 04 Oct 2026 02:20:10 +0000
Message-ID: <570024.patch.a985c016dae8@nixpkgs.nixlore.dev>
In-Reply-To: <570024@nixpkgs.nixlore.dev>
References: <570024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570024/commits/a985c016dae8863fded7ba3b2d018f7b0d3c6721
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: nixos/nixpkgs#325892
---
 pkgs/by-name/bo/bore/package.nix                    | 2 +-
 pkgs/by-name/lr/lrcalc/package.nix                  | 2 +-
 pkgs/by-name/u9/u9fs/package.nix                    | 2 +-
 pkgs/development/octave-modules/octclip/default.nix | 2 +-
 pkgs/development/octave-modules/octproj/default.nix | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bore/package.nix b/pkgs/by-name/bo/bore/package.nix
index 69926bd69aa2..09eef10efb56 100644
--- a/pkgs/by-name/bo/bore/package.nix
+++ b/pkgs/by-name/bo/bore/package.nix
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     owner = "delan";
     repo = "nonymous";
     rev = "${pname}-${version}";
-    sha256 = "1fdnnx7d18gj4rkv1dc6q379dqabl66zks9i0rjarjwcci8m30d9";
+    hash = "sha256-qYFRUWSMy6xkBjHp+Y2hS+GWzsCGtbBnJvKh0E63trk=";
   };
 
   cargoHash = "sha256-6uIqvX50XoWCPQ8u38rUdi4LwtMTBcNuefNmzGY+vLU=";
diff --git a/pkgs/by-name/lr/lrcalc/package.nix b/pkgs/by-name/lr/lrcalc/package.nix
index a3c0429f4a7a..52a8f9a8ba1f 100644
--- a/pkgs/by-name/lr/lrcalc/package.nix
+++ b/pkgs/by-name/lr/lrcalc/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "asbuch";
     repo = "lrcalc";
     rev = "lrcalc-${finalAttrs.version}";
-    sha256 = "0s3amf3z75hnrjyszdndrvk4wp5p630dcgyj341i6l57h43d1p4k";
+    hash = "sha256-k9zQBoGnUBMDGdI/1sAwt1xO5s7Ntq+9zBaW84eramg=";
   };
 
   doCheck = true;
diff --git a/pkgs/by-name/u9/u9fs/package.nix b/pkgs/by-name/u9/u9fs/package.nix
index dc9f8ee159d8..0a9f42ac2f9a 100644
--- a/pkgs/by-name/u9/u9fs/package.nix
+++ b/pkgs/by-name/u9/u9fs/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
     owner = "plan9-from-bell-labs";
     repo = "u9fs";
     rev = "d65923fd17e8b158350d3ccd6a4e32b89b15014a";
-    sha256 = "0h06l7ciikp3gzrr550z0fyrfp3y2067dfd3rxxw0q95z4l6vhy1";
+    hash = "sha256-wcNtKPklYcB7z6O5dgwQflyXvQMflJLzf+POGNmhBkA=";
   };
 
   installPhase = ''
diff --git a/pkgs/development/octave-modules/octclip/default.nix b/pkgs/development/octave-modules/octclip/default.nix
index d5bd62f5f5fb..953d9f5694c1 100644
--- a/pkgs/development/octave-modules/octclip/default.nix
+++ b/pkgs/development/octave-modules/octclip/default.nix
@@ -12,7 +12,7 @@ buildOctavePackage rec {
     owner = "jgpallero";
     repo = pname;
     rev = "OctCLIP-${version}";
-    sha256 = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
+    hash = "sha256-gG2b8Ix6bzO6O7GRACE81JCVxfXW/+ZdfoniigAEq3g=";
   };
 
   # The only compilation problem is that no formatting specifier was provided
diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
index d08115321128..83e520c04ea1 100644
--- a/pkgs/development/octave-modules/octproj/default.nix
+++ b/pkgs/development/octave-modules/octproj/default.nix
@@ -14,7 +14,7 @@ buildOctavePackage rec {
     owner = "jgpallero";
     repo = "octproj";
     rev = "OctPROJ-${version}";
-    sha256 = "sha256-0QDlpfqFTSndUPkOslugDBM0UBKiusZwKGFuDrco7X4=";
+    hash = "sha256-0QDlpfqFTSndUPkOslugDBM0UBKiusZwKGFuDrco7X4=";
   };
 
   # The sed changes below allow for the package to be compiled.
