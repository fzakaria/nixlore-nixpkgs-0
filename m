From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-simplification: 0.1.12 -> 0.1.13
Date: Thu, 25 Dec 2025 09:48:14 +0000
Message-ID: <474044.patch.96b8b69a8b84@nixpkgs.nixlore.dev>
In-Reply-To: <474044@nixpkgs.nixlore.dev>
References: <474044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474044/commits/96b8b69a8b844da0ff728b9e1490446a85d26925
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fast-simplification/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fast-simplification/default.nix b/pkgs/development/python-modules/fast-simplification/default.nix
index 37d444ff11d7..93ecaf08697c 100644
--- a/pkgs/development/python-modules/fast-simplification/default.nix
+++ b/pkgs/development/python-modules/fast-simplification/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "fast-simplification";
-  version = "0.1.12";
+  version = "0.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyvista";
     repo = "fast-simplification";
     tag = "v${version}";
-    hash = "sha256-OhVJKYmJR+A6JDaM/7Bfkc4PNlhsc6NgRNU+SokCg1U=";
+    hash = "sha256-MgAOGB4wJQ68GyotaxiR9Xdho+TckHKEglQvCE2TWVY=";
   };
 
   build-system = [
