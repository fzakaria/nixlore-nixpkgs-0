From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybigwig: 0.3.29 -> 0.3.30
Date: Sat, 21 Nov 2026 06:30:44 +0000
Message-ID: <591187.patch.1b6f30b8ba57@nixpkgs.nixlore.dev>
In-Reply-To: <591187@nixpkgs.nixlore.dev>
References: <591187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591187/commits/1b6f30b8ba5769413e4006bb11ac93e87431e4c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybigwig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
index 1c85b37a47a5..69f73c5f0d67 100644
--- a/pkgs/development/python-modules/pybigwig/default.nix
+++ b/pkgs/development/python-modules/pybigwig/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pybigwig";
-  version = "0.3.29";
+  version = "0.3.30";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "deeptools";
     repo = "pyBigWig";
     tag = version;
-    hash = "sha256-4NjD2pJTmE8Ea4hJeI4wTDFyp9FMV+Lm/RZwARO3tiE=";
+    hash = "sha256-sDwm9sfczvI9bWLBWhJ2o9h0ivmBo9xxZtHZQ+nCjoY=";
   };
 
   buildInputs = [ zlib ];
