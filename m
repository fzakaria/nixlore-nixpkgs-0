From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybigwig: 0.3.28 -> 0.3.29
Date: Mon, 09 Nov 2026 04:54:06 +0000
Message-ID: <585261.patch.80a86358dafa@nixpkgs.nixlore.dev>
In-Reply-To: <585261@nixpkgs.nixlore.dev>
References: <585261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585261/commits/80a86358dafa3411fce3f87f404458b1babf86e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybigwig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
index b6518e8f3e50..1c85b37a47a5 100644
--- a/pkgs/development/python-modules/pybigwig/default.nix
+++ b/pkgs/development/python-modules/pybigwig/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pybigwig";
-  version = "0.3.28";
+  version = "0.3.29";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deeptools";
     repo = "pyBigWig";
     tag = version;
-    hash = "sha256-iVyr9rMpTHjumCjBsXWT7e5IkyJitKx4jD4dRJafRkw=";
+    hash = "sha256-4NjD2pJTmE8Ea4hJeI4wTDFyp9FMV+Lm/RZwARO3tiE=";
   };
 
   buildInputs = [ zlib ];
