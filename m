From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geoarrow-c: 0.3.1 -> 0.4.0
Date: Tue, 29 Sep 2026 13:28:34 +0000
Message-ID: <568257.patch.cb264cd9c004@nixpkgs.nixlore.dev>
In-Reply-To: <568257@nixpkgs.nixlore.dev>
References: <568257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568257/commits/cb264cd9c004b4409669d807d6d649670a02c3a7
X-GitHub-Login: r-ryantm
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
