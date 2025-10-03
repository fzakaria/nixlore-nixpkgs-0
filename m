From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fenics-ufl: 2025.1.0 -> 2025.2.0
Date: Fri, 03 Oct 2025 18:32:54 +0000
Message-ID: <448297.patch.fa802438101f@nixpkgs.nixlore.dev>
In-Reply-To: <448297@nixpkgs.nixlore.dev>
References: <448297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448297/commits/fa802438101f2ff86d4c85a75edefe914d740fdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fenics-ufl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fenics-ufl/default.nix b/pkgs/development/python-modules/fenics-ufl/default.nix
index 61da6b3924e7..10bed13a147a 100644
--- a/pkgs/development/python-modules/fenics-ufl/default.nix
+++ b/pkgs/development/python-modules/fenics-ufl/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "fenics-ufl";
-  version = "2025.1.0";
+  version = "2025.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenics";
     repo = "ufl";
     tag = version;
-    hash = "sha256-4WKUtW6cLvgazyjp1vpDWZa54QeCbbP3LE1C3dv5QFc=";
+    hash = "sha256-REDjNiUM3bd166Pq92P9Yl4Ff9C9hFNjTWWO1FElHrU=";
   };
 
   build-system = [
