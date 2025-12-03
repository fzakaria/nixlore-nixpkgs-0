From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytomlpp: 1.0.14 -> 1.1.0
Date: Wed, 03 Dec 2025 10:47:33 +0000
Message-ID: <467441.patch.f41a729d22eb@nixpkgs.nixlore.dev>
In-Reply-To: <467441@nixpkgs.nixlore.dev>
References: <467441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467441/commits/f41a729d22eba19e099e80ebf75555ac7246b325
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytomlpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytomlpp/default.nix b/pkgs/development/python-modules/pytomlpp/default.nix
index ba70ab2f78ae..0e7930d0db8e 100644
--- a/pkgs/development/python-modules/pytomlpp/default.nix
+++ b/pkgs/development/python-modules/pytomlpp/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pytomlpp";
-  version = "1.0.14";
+  version = "1.1.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     repo = "pytomlpp";
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-P41jEs1ShpiuSenreE4ykesY2wgBaR7TUKuv3tcD5J0=";
+    hash = "sha256-RRsjnZK0FJiSkpWxurs9vJFyo2SUAKyFKXoJ8bcsHKI=";
   };
 
   # The latest setuptools has deprecated `setup_requires` and will attempt to automatically invoke `pip` to install dependencies during the build.
