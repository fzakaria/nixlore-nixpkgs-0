From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vsure: 2.6.8 -> 2.6.9
Date: Fri, 15 May 2026 09:04:57 +0000
Message-ID: <520368.patch.5a795edc6780@nixpkgs.nixlore.dev>
In-Reply-To: <520368@nixpkgs.nixlore.dev>
References: <520368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520368/commits/5a795edc67801eff7455e087d60c1940adea3233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vsure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vsure/default.nix b/pkgs/development/python-modules/vsure/default.nix
index 34edb2635432..896ef9cd59e6 100644
--- a/pkgs/development/python-modules/vsure/default.nix
+++ b/pkgs/development/python-modules/vsure/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "vsure";
-  version = "2.6.8";
+  version = "2.6.9";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-dz7Ud8sOIz/w9IiRgDZWDln65efgf6skNmECwg+MRw0=";
+    hash = "sha256-BdUQB7usj1UwMS4AewUtaWWTl1otamCviX2MF/+x9ic=";
   };
 
   propagatedBuildInputs = [
