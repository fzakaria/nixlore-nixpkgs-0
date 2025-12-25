From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cexprtk: 0.4.1 -> 0.4.2
Date: Thu, 25 Dec 2025 04:58:07 +0000
Message-ID: <474011.patch.d1f4fdeaaa89@nixpkgs.nixlore.dev>
In-Reply-To: <474011@nixpkgs.nixlore.dev>
References: <474011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474011/commits/d1f4fdeaaa89fd2f9fad5da461b39a7a7f29a89f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cexprtk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cexprtk/default.nix b/pkgs/development/python-modules/cexprtk/default.nix
index dbe641016cb2..560475ebb3be 100644
--- a/pkgs/development/python-modules/cexprtk/default.nix
+++ b/pkgs/development/python-modules/cexprtk/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "cexprtk";
-  version = "0.4.1";
+  version = "0.4.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QhftIybufVPO/YbLFycR4qYEAtQMcRPP5jKS6o6dFZg=";
+    hash = "sha256-sBLkHco0u2iEsdUxmPW2ONP/Fe08p0fOVJLmzz3t4os=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
