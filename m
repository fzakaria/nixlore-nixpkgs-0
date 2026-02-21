From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linuxpy: 0.23.0 -> 0.24.0
Date: Sat, 21 Feb 2026 19:29:23 +0000
Message-ID: <492845.patch.d5c600301d56@nixpkgs.nixlore.dev>
In-Reply-To: <492845@nixpkgs.nixlore.dev>
References: <492845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492845/commits/d5c600301d568d5917e687dc9bad4084a232b329
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linuxpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
index 4673a2166736..e67d61ea51bc 100644
--- a/pkgs/development/python-modules/linuxpy/default.nix
+++ b/pkgs/development/python-modules/linuxpy/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "linuxpy";
-  version = "0.23.0";
+  version = "0.24.0";
 
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-q3gPUJL8M1krSjcPZokmMNxE+g1WLWFJYP4g6Q5/APc=";
+    sha256 = "sha256-K0RDTSjUklfoWaSDAmeiWqS1Gx0in5X3nQJa5/Gl0w4=";
   };
 
   pythonImportsCheck = [ "linuxpy" ];
