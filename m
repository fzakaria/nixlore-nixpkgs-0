From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycdlib: 1.21.0 -> 1.22.0
Date: Mon, 12 Oct 2026 11:43:26 +0000
Message-ID: <573163.patch.ca214b094efe@nixpkgs.nixlore.dev>
In-Reply-To: <573163@nixpkgs.nixlore.dev>
References: <573163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573163/commits/ca214b094efe1574d2d035e60d9352206bc7e4af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycdlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycdlib/default.nix b/pkgs/development/python-modules/pycdlib/default.nix
index eaa4eecb4b8d..067d6c12853d 100644
--- a/pkgs/development/python-modules/pycdlib/default.nix
+++ b/pkgs/development/python-modules/pycdlib/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pycdlib";
-  version = "1.21.0";
+  version = "1.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clalancette";
     repo = "pycdlib";
     tag = "v${version}";
-    hash = "sha256-8GRbjTkTT7xl/SpHoVdFZq8ZMDitdbhpEiN41RwAWnk=";
+    hash = "sha256-YZ1o6wVvSF3Kvm1NvJ9FomAObLwwiaxLa1Xj9CuyeQc=";
   };
 
   build-system = [ setuptools ];
