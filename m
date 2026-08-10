From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mayavi: 4.8.3 -> 4.9.0
Date: Mon, 10 Aug 2026 23:35:24 +0000
Message-ID: <551304.patch.08a4d4d71d18@nixpkgs.nixlore.dev>
In-Reply-To: <551304@nixpkgs.nixlore.dev>
References: <551304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551304/commits/08a4d4d71d18b933acdc676ab9693118451e69b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayavi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index ce20398a4e0b..23b8a2cc0f57 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage rec {
   pname = "mayavi";
-  version = "4.8.3";
+  version = "4.9.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-72nMvfWPIPGzlJMNXjoW3aSxo5rcvHb3mr0mSD0prPU=";
+    hash = "sha256-0Sz7Nipliw2Z8IgYSrttyoBdiszEN71egTHCIZh3g94=";
   };
 
   nativeBuildInputs = [ wrapQtAppsHook ];
