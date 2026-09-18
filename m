From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spatialmath-python: 1.1.17 -> 1.1.18
Date: Fri, 18 Sep 2026 23:41:28 +0000
Message-ID: <564748.patch.14b283c7d0f6@nixpkgs.nixlore.dev>
In-Reply-To: <564748@nixpkgs.nixlore.dev>
References: <564748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564748/commits/14b283c7d0f6c2909bdab2efbdb34a66a4d09e27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/spatialmath-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spatialmath-python/default.nix b/pkgs/development/python-modules/spatialmath-python/default.nix
index 816390713801..f9863e8ed659 100644
--- a/pkgs/development/python-modules/spatialmath-python/default.nix
+++ b/pkgs/development/python-modules/spatialmath-python/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spatialmath-python";
-  version = "1.1.17";
+  version = "1.1.18";
   pyproject = true;
 
   src = fetchPypi {
     pname = "spatialmath_python";
     inherit (finalAttrs) version;
-    hash = "sha256-kRzJLAcKDQxa/VI34N86kiRw/H5LxNA0pl1HyAlujPg=";
+    hash = "sha256-39JluT9RUsAuuMBb/I1fgg52yqcVrL33u48tYKarIuw=";
   };
 
   build-system = [
