From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-bio: 0.7.0 -> 0.7.1
Date: Thu, 30 Oct 2025 17:53:53 +0000
Message-ID: <457048.patch.3b60c6b75c73@nixpkgs.nixlore.dev>
In-Reply-To: <457048@nixpkgs.nixlore.dev>
References: <457048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457048/commits/3b60c6b75c737d1a99eff65dd99d51e9d12369f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-bio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
index 151ae1f21f42..efd1efa07969 100644
--- a/pkgs/development/python-modules/scikit-bio/default.nix
+++ b/pkgs/development/python-modules/scikit-bio/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "scikit-bio";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-bio";
     repo = "scikit-bio";
     tag = version;
-    hash = "sha256-M0P5DUAMlRTkaIPbxSvO99N3y5eTrkg4NMlkIpGr4/g=";
+    hash = "sha256-TKMbOG5XPUxTy7sW5fE2t7UyavpKp6Y9lbkjE5nFm7o=";
   };
 
   build-system = [
