From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.debtcollector: 3.1.0 -> 3.2.0
Date: Wed, 25 Nov 2026 16:29:28 +0000
Message-ID: <593149.patch.4b3d40211cc9@nixpkgs.nixlore.dev>
In-Reply-To: <593149@nixpkgs.nixlore.dev>
References: <593149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593149/commits/4b3d40211cc9f4c911b1d223e90932d5b975c585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/debtcollector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/debtcollector/default.nix b/pkgs/development/python-modules/debtcollector/default.nix
index 137a69a87cc4..387574dfcac0 100644
--- a/pkgs/development/python-modules/debtcollector/default.nix
+++ b/pkgs/development/python-modules/debtcollector/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "debtcollector";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "debtcollector";
     tag = finalAttrs.version;
-    hash = "sha256-q5A7ZIPMELEIyK7TYL+Eipy1R/h8S6RwIYwgn/Vbzc8=";
+    hash = "sha256-9wKX5yAokOl0DblVCJ/Q/frCnyS+tU3ceYPkjXndrTs=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
