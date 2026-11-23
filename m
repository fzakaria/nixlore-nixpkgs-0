From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wavinsentio: 0.5.5 -> 0.5.6
Date: Mon, 23 Nov 2026 10:45:42 +0000
Message-ID: <592072.patch.ecebcd15b206@nixpkgs.nixlore.dev>
In-Reply-To: <592072@nixpkgs.nixlore.dev>
References: <592072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592072/commits/ecebcd15b206bc5a3a0cb2c732ba7d8a1823fde4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wavinsentio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wavinsentio/default.nix b/pkgs/development/python-modules/wavinsentio/default.nix
index 8597c26f6e7e..b40dcbfbcb3b 100644
--- a/pkgs/development/python-modules/wavinsentio/default.nix
+++ b/pkgs/development/python-modules/wavinsentio/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "wavinsentio";
-  version = "0.5.5";
+  version = "0.5.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Xw21JeQA0OMtyATey+LYmf3tRDcSME1bkQeAK0wFhHU=";
+    hash = "sha256-tbyS6C16Ojkl5Dkh2325awXHI9P28wlz/dV3gTs27YU=";
   };
 
   build-system = [ setuptools ];
