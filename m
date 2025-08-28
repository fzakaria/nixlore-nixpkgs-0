From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fixerio: 1.0.0-alpha -> 0.1.1
Date: Thu, 28 Aug 2025 13:47:19 +0000
Message-ID: <437914.patch.b1cb53f98aee@nixpkgs.nixlore.dev>
In-Reply-To: <437914@nixpkgs.nixlore.dev>
References: <437914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437914/commits/b1cb53f98aee2b113ce2592679b21bf12b3c898f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fixerio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fixerio/default.nix b/pkgs/development/python-modules/fixerio/default.nix
index 8d8da7ae122a..aa3610f963b3 100644
--- a/pkgs/development/python-modules/fixerio/default.nix
+++ b/pkgs/development/python-modules/fixerio/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "fixerio";
-  version = "1.0.0-alpha";
+  version = "0.1.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "amatellanes";
     repo = "fixerio";
     rev = "v${version}";
-    sha256 = "009h1mys175xdyznn5bl980vly40544s4ph1zcgqwg2i2ic93gvb";
+    sha256 = "sha256-systEQFieqRgKQGxTEXlwFtJd12bnCOanHfpw2TROs0=";
   };
 
   propagatedBuildInputs = [ requests ];
