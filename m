From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytomlpp: 1.0.13 -> 1.0.14
Date: Thu, 28 Aug 2025 15:57:18 +0000
Message-ID: <437960.patch.69857a2b1ae0@nixpkgs.nixlore.dev>
In-Reply-To: <437960@nixpkgs.nixlore.dev>
References: <437960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437960/commits/69857a2b1ae0b4d3d4e2acff1e1b213692bc38a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytomlpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytomlpp/default.nix b/pkgs/development/python-modules/pytomlpp/default.nix
index 12d6e311251c..c8954b43c20f 100644
--- a/pkgs/development/python-modules/pytomlpp/default.nix
+++ b/pkgs/development/python-modules/pytomlpp/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pytomlpp";
-  version = "1.0.13";
+  version = "1.0.14";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     repo = "pytomlpp";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-QJeXvj1M3Vq5ctmx7RhczONsPRXAecv3WhJgKWtNK+M=";
+    hash = "sha256-P41jEs1ShpiuSenreE4ykesY2wgBaR7TUKuv3tcD5J0=";
   };
 
   buildInputs = [ pybind11 ];
