From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mariadb: 1.1.14 -> 1.1.15
Date: Mon, 12 Oct 2026 17:34:03 +0000
Message-ID: <573291.patch.f68e73128eae@nixpkgs.nixlore.dev>
In-Reply-To: <573291@nixpkgs.nixlore.dev>
References: <573291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573291/commits/f68e73128eae9f2ebfda6c74f229773710bf9f52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
index 01f05fb1dfef..8c926b01dd20 100644
--- a/pkgs/development/python-modules/mariadb/default.nix
+++ b/pkgs/development/python-modules/mariadb/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "mariadb";
-  version = "1.1.14";
+  version = "1.1.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mariadb-corporation";
     repo = "mariadb-connector-python";
     tag = "v${version}";
-    hash = "sha256-BPyEBQ5M/kqTKpZX/incgTX/+E1dMZW98GuywsBeCJw=";
+    hash = "sha256-iFYffZdOaydFeWsHktc8PVr1njxT504ToL2SVCWgPGU=";
   };
 
   build-system = [ setuptools ];
