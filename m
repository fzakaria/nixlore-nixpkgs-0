From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastdotcom: 0.0.6 -> 0.0.7
Date: Mon, 09 Mar 2026 09:33:43 +0000
Message-ID: <498173.patch.f0c1064caa67@nixpkgs.nixlore.dev>
In-Reply-To: <498173@nixpkgs.nixlore.dev>
References: <498173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498173/commits/f0c1064caa67e681f115180b2f1f4fee615cdb99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastdotcom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastdotcom/default.nix b/pkgs/development/python-modules/fastdotcom/default.nix
index 6563c1b39d9b..839ab6fdf9c7 100644
--- a/pkgs/development/python-modules/fastdotcom/default.nix
+++ b/pkgs/development/python-modules/fastdotcom/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "fastdotcom";
-  version = "0.0.6";
+  version = "0.0.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "fastdotcom";
     inherit version;
-    hash = "sha256-DAj5Bp8Vlg/NQSnz0yF/nHlIO7kStHlBABwvTWHVsIo=";
+    hash = "sha256-ozQ0d1CIIsMOdvK9UhRnr2c2fmIzkZcpjZrjZjfnknI=";
   };
 
   build-system = [ setuptools ];
