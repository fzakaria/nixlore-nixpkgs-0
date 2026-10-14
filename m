From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfxa: 0.8.2 -> 0.9.0
Date: Wed, 14 Oct 2026 21:54:52 +0000
Message-ID: <574165.patch.2a3638134905@nixpkgs.nixlore.dev>
In-Reply-To: <574165@nixpkgs.nixlore.dev>
References: <574165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574165/commits/2a3638134905ab4271c4a9a0f9e6370aaaea5f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfxa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfxa/default.nix b/pkgs/development/python-modules/pyfxa/default.nix
index 4ca04d4462fe..ed27868305ae 100644
--- a/pkgs/development/python-modules/pyfxa/default.nix
+++ b/pkgs/development/python-modules/pyfxa/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "pyfxa";
-  version = "0.8.2";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gq/OfpKjw6BSbGKTXbRa2crxleJJoj0BN4Ful1npWlw=";
+    hash = "sha256-a2BfT4Yq6OR0znESJoXB9eoELr5PHryW/+D4L3bFlV0=";
   };
 
   build-system = [ hatchling ];
