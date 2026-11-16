From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioairzone-cloud: 0.7.3 -> 0.7.4
Date: Mon, 16 Nov 2026 04:07:50 +0000
Message-ID: <588882.patch.7e63b5f2d95f@nixpkgs.nixlore.dev>
In-Reply-To: <588882@nixpkgs.nixlore.dev>
References: <588882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588882/commits/7e63b5f2d95f67a62f09451967136ebdde36b072
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioairzone-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioairzone-cloud/default.nix b/pkgs/development/python-modules/aioairzone-cloud/default.nix
index 43767e2612cb..835cbb33e0a6 100644
--- a/pkgs/development/python-modules/aioairzone-cloud/default.nix
+++ b/pkgs/development/python-modules/aioairzone-cloud/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "aioairzone-cloud";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Noltari";
     repo = "aioairzone-cloud";
     tag = version;
-    hash = "sha256-tJow5CRdqF5j39XmyuepaZwR+OXxk4SNyPssR6Xv/cI=";
+    hash = "sha256-wqKUjXeyauWCSeA12u1D1lP+GnWcCy/yNzDNaHsxby8=";
   };
 
   build-system = [ setuptools ];
