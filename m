From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyzipper: 0.3.6 -> 0.4.0
Date: Fri, 15 May 2026 02:41:28 +0000
Message-ID: <520301.patch.c29ddc4b889a@nixpkgs.nixlore.dev>
In-Reply-To: <520301@nixpkgs.nixlore.dev>
References: <520301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520301/commits/c29ddc4b889af1134a1907863089e4faa9be9474
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzipper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzipper/default.nix b/pkgs/development/python-modules/pyzipper/default.nix
index a28ebf8fb69a..a1530e622e17 100644
--- a/pkgs/development/python-modules/pyzipper/default.nix
+++ b/pkgs/development/python-modules/pyzipper/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyzipper";
-  version = "0.3.6";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danifus";
     repo = "pyzipper";
     tag = "v${version}";
-    hash = "sha256-+fZXoAUeB/bUI3LrIFlMTktJgn+GNFBiDHvH2Jgo0pg=";
+    hash = "sha256-an+DmsyoIAwYvYXGFnJ/3+KIf6sqNJlA7uJp0leV18I=";
   };
 
   __darwinAllowLocalNetworking = true;
