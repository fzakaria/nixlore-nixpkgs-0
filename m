From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py3status: 3.63 -> 3.64
Date: Wed, 22 Jul 2026 05:40:55 +0000
Message-ID: <544441.patch.6138d2d546fd@nixpkgs.nixlore.dev>
In-Reply-To: <544441@nixpkgs.nixlore.dev>
References: <544441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544441/commits/6138d2d546fd2a81232d7161c3714ff2605378f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py3status/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index eb2acfbc97c9..81a2b6391579 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -28,12 +28,12 @@
 
 buildPythonPackage rec {
   pname = "py3status";
-  version = "3.63";
+  version = "3.64";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-k9zkbkgw+rD/0JxQyxT5xdEgdDmY/y7zCw6wGo+2Xhg=";
+    hash = "sha256-7hafyW7jq/8Xk4POAohX6sNViJ+Azuqs5/0i1JqCqr0=";
   };
 
   nativeBuildInputs = [
