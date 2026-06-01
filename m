From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.capstone: migrate to pyproject
Date: Mon, 01 Jun 2026 11:16:08 +0000
Message-ID: <526704.patch.d11cfafeb740@nixpkgs.nixlore.dev>
In-Reply-To: <526704@nixpkgs.nixlore.dev>
References: <526704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526704/commits/d11cfafeb74004ef73d0d379835d66cd5cb7ae7c
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/capstone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
index 7d734da98a29..5ce9188ebd6e 100644
--- a/pkgs/development/python-modules/capstone/default.nix
+++ b/pkgs/development/python-modules/capstone/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "capstone";
   version = lib.getVersion capstone;
-  format = "setuptools";
+  pyproject = true;
 
   src = capstone.src;
   sourceRoot = "${src.name}/bindings/python";
