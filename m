From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oslex: 0.1.3 -> 2.0.0
Date: Fri, 15 May 2026 06:41:52 +0000
Message-ID: <520337.patch.e8537da032e2@nixpkgs.nixlore.dev>
In-Reply-To: <520337@nixpkgs.nixlore.dev>
References: <520337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520337/commits/e8537da032e2027e3096f09191ce167d2e23d584
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslex/default.nix b/pkgs/development/python-modules/oslex/default.nix
index 5eeec6baab23..8626d9486c77 100644
--- a/pkgs/development/python-modules/oslex/default.nix
+++ b/pkgs/development/python-modules/oslex/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "oslex";
-  version = "0.1.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petamas";
     repo = "oslex";
     tag = "release/v${version}";
-    hash = "sha256-OcmBtxGS1Cq2kEcxF0Il62LUGbAAcG4lieokr/nK2/4=";
+    hash = "sha256-BTyLL3tb1P8VMGvTgoHGmwvFqf3gOyXOI+YmHuEjrKc=";
   };
 
   build-system = [
