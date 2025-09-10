From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blacken-docs: 1.19.1 -> 1.20.0
Date: Wed, 10 Sep 2025 01:12:32 +0000
Message-ID: <441634.patch.a6e992f3ac94@nixpkgs.nixlore.dev>
In-Reply-To: <441634@nixpkgs.nixlore.dev>
References: <441634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441634/commits/a6e992f3ac94075ee4a0ec9332fea6535a535c58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blacken-docs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blacken-docs/default.nix b/pkgs/development/python-modules/blacken-docs/default.nix
index 638d8e5f2260..ac6be3d46951 100644
--- a/pkgs/development/python-modules/blacken-docs/default.nix
+++ b/pkgs/development/python-modules/blacken-docs/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "blacken-docs";
-  version = "1.19.1";
+  version = "1.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = "blacken-docs";
     tag = version;
-    hash = "sha256-cMnwOrkOma+su4CDheHRd484pG4GMSm+i/Xcus3E+m8=";
+    hash = "sha256-A8hSpywuhdS+RNm3QQJ11ofWrYZgiOFRwIoD3mlwc4k=";
   };
 
   build-system = [ setuptools ];
