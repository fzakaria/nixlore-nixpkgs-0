From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykmtronic: 0.3.0 -> 0.4.0
Date: Wed, 30 Sep 2026 10:48:46 +0000
Message-ID: <568583.patch.c382bdbe3778@nixpkgs.nixlore.dev>
In-Reply-To: <568583@nixpkgs.nixlore.dev>
References: <568583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568583/commits/c382bdbe377864865ee6a94c41b0d076473f81a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykmtronic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykmtronic/default.nix b/pkgs/development/python-modules/pykmtronic/default.nix
index adc16ed59cd9..041173eddec7 100644
--- a/pkgs/development/python-modules/pykmtronic/default.nix
+++ b/pkgs/development/python-modules/pykmtronic/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pykmtronic";
-  version = "0.3.0";
+  version = "0.4.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8qLyBJp7C93x0PWbgDAtNEDJ5VLNfwZ3DRZfudRCBgo=";
+    hash = "sha256-RRB4NxDzXCfaPSnc8FJF8ikGqnAzfHkS6Nasjr3Y4qk=";
   };
 
   propagatedBuildInputs = [
