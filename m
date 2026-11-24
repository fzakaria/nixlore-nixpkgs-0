From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymetno: 0.13.0 -> 0.14.0
Date: Tue, 24 Nov 2026 19:32:50 +0000
Message-ID: <592688.patch.8817f03c63a4@nixpkgs.nixlore.dev>
In-Reply-To: <592688@nixpkgs.nixlore.dev>
References: <592688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592688/commits/8817f03c63a40f0e7125e0b1eb2a21cde97153db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymetno/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymetno/default.nix b/pkgs/development/python-modules/pymetno/default.nix
index ed2da81a1f8c..cf0255ff2313 100644
--- a/pkgs/development/python-modules/pymetno/default.nix
+++ b/pkgs/development/python-modules/pymetno/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pymetno";
-  version = "0.13.0";
+  version = "0.14.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "PyMetno";
     tag = version;
-    hash = "sha256-0QODCJmGxgSKsTbsq4jsoP3cTy/0y6hq63j36bj7Dvo=";
+    hash = "sha256-ewLvA0nyrsmcR5JcdUKHqaf7eHM86sV/wzgpzGuW0LE=";
   };
 
   propagatedBuildInputs = [
