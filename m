From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-yasg: 1.21.14 -> 1.21.15
Date: Wed, 11 Mar 2026 20:59:51 +0000
Message-ID: <499026.patch.35f155b55462@nixpkgs.nixlore.dev>
In-Reply-To: <499026@nixpkgs.nixlore.dev>
References: <499026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499026/commits/35f155b554625e63c6fc6ecaa42d5a4b0f07a8f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-yasg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-yasg/default.nix b/pkgs/development/python-modules/drf-yasg/default.nix
index 16130db8b06d..5ead3ed05c7a 100644
--- a/pkgs/development/python-modules/drf-yasg/default.nix
+++ b/pkgs/development/python-modules/drf-yasg/default.nix
@@ -19,13 +19,13 @@
 
 buildPythonPackage rec {
   pname = "drf-yasg";
-  version = "1.21.14";
+  version = "1.21.15";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "drf_yasg";
-    hash = "sha256-aNYtX3UFYRupV3EVyDs2IRzCDZdIpQzpWkSr5BFyfRA=";
+    hash = "sha256-74aDjE7xDc06wevyvmAcvgKXi5mWccqkNmf3yduWFGg=";
   };
 
   postPatch = ''
