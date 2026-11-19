From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lib50: 3.2.2 -> 3.2.3
Date: Thu, 19 Nov 2026 19:46:46 +0000
Message-ID: <590568.patch.ba21a0728413@nixpkgs.nixlore.dev>
In-Reply-To: <590568@nixpkgs.nixlore.dev>
References: <590568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590568/commits/ba21a072841396c95fc5065d42760281ad769176
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lib50/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lib50/default.nix b/pkgs/development/python-modules/lib50/default.nix
index 2185400d50e5..aa0b195408ff 100644
--- a/pkgs/development/python-modules/lib50/default.nix
+++ b/pkgs/development/python-modules/lib50/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "lib50";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   # latest GitHub release is several years old. Pypi is up to date.
   src = fetchPypi {
     pname = "lib50";
     inherit version;
-    hash = "sha256-0An1J09FajPj6PPCmfegdi1qVi0SrNytBEZX1hL+8jY=";
+    hash = "sha256-8qQVDb269uq0aGCy6bVwg/e43KxnzjPUozB3+fhPMlI=";
   };
 
   build-system = [ setuptools ];
