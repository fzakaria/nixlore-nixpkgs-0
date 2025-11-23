From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeffects: 8.0.3 -> 8.0.4
Date: Sun, 23 Nov 2025 17:28:30 +0000
Message-ID: <464327.patch.e4847fba3f78@nixpkgs.nixlore.dev>
In-Reply-To: <464327@nixpkgs.nixlore.dev>
References: <464327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464327/commits/e4847fba3f7820dedb8fab1fe6516a94f8c206b8
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeffects/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 8de32103610a..1ab29004708f 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -47,6 +47,7 @@ let
     ;
   inherit (kdePackages)
     appstream-qt
+    breeze
     breeze-icons
     extra-cmake-modules
     kcolorscheme
@@ -60,13 +61,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "easyeffects";
-  version = "8.0.3";
+  version = "8.0.4";
 
   src = fetchFromGitHub {
     owner = "wwmm";
     repo = "easyeffects";
     tag = "v${version}";
-    hash = "sha256-N1VxA68IzNPZcDodoFTdQ0zpS5hCrHyLjP8Y/bqO/JA=";
+    hash = "sha256-K2oPY38SF8Xkg6uAh1xi8T380EwM7AWKDmLeYU0p2SQ=";
   };
 
   patches = [ ./qmlmodule-fix.patch ];
@@ -82,6 +83,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     appstream-qt
+    breeze
     breeze-icons
     deepfilternet
     fftw
