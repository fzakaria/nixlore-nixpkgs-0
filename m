From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biocframe: 0.6.3 -> 0.7.2
Date: Mon, 12 Jan 2026 08:31:29 +0000
Message-ID: <479280.patch.f7c044f3ee90@nixpkgs.nixlore.dev>
In-Reply-To: <479280@nixpkgs.nixlore.dev>
References: <479280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479280/commits/f7c044f3ee90c5f9762bcd166eaaf6d2ad187df8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biocframe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/biocframe/default.nix b/pkgs/development/python-modules/biocframe/default.nix
index bb6f77f0d68c..3eee6572e828 100644
--- a/pkgs/development/python-modules/biocframe/default.nix
+++ b/pkgs/development/python-modules/biocframe/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "biocframe";
-  version = "0.6.3";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BiocPy";
     repo = "BiocFrame";
     tag = "${version}";
-    hash = "sha256-HeXQEVDGrr/oEGqLcKgq2RLDA58sbYtc2O6oEdFxrIw=";
+    hash = "sha256-2O4YINYo9ehiBuZSHZmBmNIwud7GkNzAMWEv2/7oSs8=";
   };
 
   build-system = [
