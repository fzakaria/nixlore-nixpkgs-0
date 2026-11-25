From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.geoarrow-c: 0.3.1 -> 0.4.0
Date: Wed, 25 Nov 2026 16:40:09 +0000
Message-ID: <593151.patch.31117aee3896@nixpkgs.nixlore.dev>
In-Reply-To: <593151@nixpkgs.nixlore.dev>
References: <593151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593151/commits/31117aee3896ddfc6061c2f8241d92648b03a918
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geoarrow-c/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-c/default.nix b/pkgs/development/python-modules/geoarrow-c/default.nix
index 98d374798857..f2cc0c383cb5 100644
--- a/pkgs/development/python-modules/geoarrow-c/default.nix
+++ b/pkgs/development/python-modules/geoarrow-c/default.nix
@@ -11,14 +11,14 @@
 }:
 buildPythonPackage rec {
   pname = "geoarrow-c";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "geoarrow-c";
     owner = "geoarrow";
     tag = "geoarrow-c-python-${version}";
-    hash = "sha256-cSvFCIMHuwDh83DT3R3V86S+RjPzhqcnTaFXqKL43Ns=";
+    hash = "sha256-hPVtrhzxhImn5rw2TU5149UctKKSF/qva4gtvKvbzbw=";
   };
 
   sourceRoot = "${src.name}/python/geoarrow-c";
