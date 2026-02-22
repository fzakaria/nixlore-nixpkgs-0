From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyomo: 6.9.5 -> 6.10.1
Date: Sun, 22 Feb 2026 21:32:43 +0000
Message-ID: <493136.patch.64de379e0530@nixpkgs.nixlore.dev>
In-Reply-To: <493136@nixpkgs.nixlore.dev>
References: <493136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493136/commits/64de379e05301cb1bd17958d4d0dc7f76b3a1d17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyomo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
index db4c5a39933f..1c6d6a33a0da 100644
--- a/pkgs/development/python-modules/pyomo/default.nix
+++ b/pkgs/development/python-modules/pyomo/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pyomo";
-  version = "6.9.5";
+  version = "6.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "pyomo";
     owner = "pyomo";
     tag = version;
-    hash = "sha256-DHA/OukSK1p65imJEZg7hbErJGL7aQiDbW4vUUuSEko=";
+    hash = "sha256-+LMjvUFGlRsWl8TaGC4ist63Gzwi+xfpeAnNY8Fws/M=";
   };
 
   build-system = [
