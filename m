From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic_1: 1.10.21 -> 1.10.24
Date: Mon, 29 Sep 2025 01:24:25 +0000
Message-ID: <447040.patch.1e01b9e0d3f6@nixpkgs.nixlore.dev>
In-Reply-To: <447040@nixpkgs.nixlore.dev>
References: <447040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447040/commits/1e01b9e0d3f684ed30faf3d5c61e5c4e01c21c31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index d6449035de18..40a02a959e62 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "1.10.21";
+  version = "1.10.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
     tag = "v${version}";
-    hash = "sha256-0kwqJsay+4xh+jgDStNciRPJmuqm8GzA+6ble4K4HuI=";
+    hash = "sha256-eDmVpo6tI6a1lfBOU7Bvq9Wv/+I959c7krYPzZEoQig=";
   };
 
   build-system = [
