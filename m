From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fenics-ufl: 2025.2.0 -> 2025.2.0.post0
Date: Thu, 23 Oct 2025 10:13:13 +0000
Message-ID: <454839.patch.8a96a2ec54c8@nixpkgs.nixlore.dev>
In-Reply-To: <454839@nixpkgs.nixlore.dev>
References: <454839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454839/commits/8a96a2ec54c890b273ddbe8d81d172f4875a67a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fenics-ufl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ufl/default.nix b/pkgs/development/python-modules/fenics-ufl/default.nix
index 10bed13a147a..ce475c0afd08 100644
--- a/pkgs/development/python-modules/fenics-ufl/default.nix
+++ b/pkgs/development/python-modules/fenics-ufl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "fenics-ufl";
-  version = "2025.2.0";
+  version = "2025.2.0.post0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "ufl";
     tag = version;
-    hash = "sha256-REDjNiUM3bd166Pq92P9Yl4Ff9C9hFNjTWWO1FElHrU=";
+    hash = "sha256-npNcI3iu9gfTKzHhhc/mkHDhiBe9+VNgahcxR1TF5nw=";
   };
 
   build-system = [
