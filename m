From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vl-convert-python: 1.8.0 -> 1.9.0
Date: Thu, 01 Jan 2026 22:07:04 +0000
Message-ID: <476055.patch.75338eaf84b4@nixpkgs.nixlore.dev>
In-Reply-To: <476055@nixpkgs.nixlore.dev>
References: <476055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476055/commits/75338eaf84b480161f8a74891293c24b21ce9af1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vl-convert-python/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
index 00e83458a5b3..48245b2a670c 100644
--- a/pkgs/development/python-modules/vl-convert-python/default.nix
+++ b/pkgs/development/python-modules/vl-convert-python/default.nix
@@ -11,21 +11,21 @@
 }:
 buildPythonPackage rec {
   pname = "vl-convert-python";
-  version = "1.8.0";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vega";
     repo = "vl-convert";
     tag = "v${version}";
-    hash = "sha256-jOqqqr6O/wHFwUHJ/7iE4N/JXXH1MvqQkAQJ47Ww7YI=";
+    hash = "sha256-W23cau2VzpvfO6DRa/40UVv4j8AbsNLfAfDaMkTyj6w=";
   };
 
   patches = [ ./libffi-sys-system-feature.patch ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-oPUpX7aMZBSsVujcXkIBNL8pk2JJ0RyBCwoVsuARkkQ=";
+    hash = "sha256-P228JMS5K0TbZYyPgKhIbZ1NviwO1jHO5dClFYerNbI=";
   };
 
   buildAndTestSubdir = "vl-convert-python";
