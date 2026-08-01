From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazr-delegates: 2.1.1 -> 4.0.0
Date: Sat, 01 Aug 2026 23:01:20 +0000
Message-ID: <548254.patch.f981c0c6ed23@nixpkgs.nixlore.dev>
In-Reply-To: <548254@nixpkgs.nixlore.dev>
References: <548254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548254/commits/f981c0c6ed238f79e1ff876fe150df3e4e0dd80b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazr-delegates/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazr-delegates/default.nix b/pkgs/development/python-modules/lazr-delegates/default.nix
index 6bc463c2fcc9..5f621affa042 100644
--- a/pkgs/development/python-modules/lazr-delegates/default.nix
+++ b/pkgs/development/python-modules/lazr-delegates/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "lazr-delegates";
-  version = "2.1.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "lazr_delegates";
     inherit version;
-    hash = "sha256-rs6yYW5Rtz8yf78SxOwrfXZwy4IL1eT2hRIV+3lsAtw=";
+    hash = "sha256-uxXCGgG1d6tfrHPaYbFU3W/NN3868C5SIHe0rhH+7Tc=";
   };
 
   build-system = [ setuptools_80 ];
