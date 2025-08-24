From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycsdr: 0.18.0 -> 0.18.2
Date: Sun, 24 Aug 2025 19:32:37 +0000
Message-ID: <436556.patch.f83c78e2513b@nixpkgs.nixlore.dev>
In-Reply-To: <436556@nixpkgs.nixlore.dev>
References: <436556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436556/commits/f83c78e2513b7decba29f50f4870c17c3e6055b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycsdr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
index cdac5ed055c1..3422e1a87a07 100644
--- a/pkgs/development/python-modules/pycsdr/default.nix
+++ b/pkgs/development/python-modules/pycsdr/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "pycsdr";
-  version = "0.18.0";
+  version = "0.18.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jketterl";
     repo = "pycsdr";
     rev = version;
-    hash = "sha256-OyfcXCcbvOOhBUkbAba3ayPzpH5z2nJWHbR6GcrCMy8=";
+    hash = "sha256-OzkH1L9bFXf+kK8OPjRXpGz+fPCs67spJfXyV28NWWQ=";
   };
 
   propagatedBuildInputs = [ csdr ];
