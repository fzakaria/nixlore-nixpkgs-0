From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyocd: 0.42.0 -> 0.46.1
Date: Thu, 18 Dec 2025 16:24:34 +0000
Message-ID: <472095.patch.f8ad1c07d0e4@nixpkgs.nixlore.dev>
In-Reply-To: <472095@nixpkgs.nixlore.dev>
References: <472095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472095/commits/f8ad1c07d0e45500fc50dbdb99e955f83984021d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyocd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyocd/default.nix b/pkgs/development/python-modules/pyocd/default.nix
index 621e520b0862..5b55f76751da 100644
--- a/pkgs/development/python-modules/pyocd/default.nix
+++ b/pkgs/development/python-modules/pyocd/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "pyocd";
-  version = "0.42.0";
+  version = "0.46.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyocd";
     repo = "pyOCD";
     tag = "v${version}";
-    hash = "sha256-VSEItt+mXiV3u3SAKQc8uGiJdT6b4nER/u6BwfaX2CM=";
+    hash = "sha256-tyqn1+TT0ziO7dmhZf4dhSbYC5/qM3Ra+nLQtoQtGIQ=";
   };
 
   pythonRelaxDeps = [ "capstone" ];
