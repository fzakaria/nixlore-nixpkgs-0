From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygmo: 2.19.7 -> 2.19.8
Date: Mon, 13 Apr 2026 00:44:53 +0000
Message-ID: <509427.patch.775ad87d09a4@nixpkgs.nixlore.dev>
In-Reply-To: <509427@nixpkgs.nixlore.dev>
References: <509427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509427/commits/775ad87d09a4da05af3856dd357c752a22dc3f45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygmo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygmo/default.nix b/pkgs/development/python-modules/pygmo/default.nix
index af1195baf61b..f39ce333b865 100644
--- a/pkgs/development/python-modules/pygmo/default.nix
+++ b/pkgs/development/python-modules/pygmo/default.nix
@@ -17,13 +17,13 @@
 toPythonModule (
   stdenv.mkDerivation rec {
     pname = "pygmo";
-    version = "2.19.7";
+    version = "2.19.8";
 
     src = fetchFromGitHub {
       owner = "esa";
       repo = "pygmo2";
       tag = "v${version}";
-      hash = "sha256-279KNnP11f5ob2senIVmbnlmhRp2p3RoZLsQRE6yJ5Q=";
+      hash = "sha256-mKdoAnYLw2qWV+dXfrr7T0K9AeifgpthUOF925nMilo=";
     };
 
     cmakeFlags = [ "-DPYGMO_INSTALL_PATH=${placeholder "out"}/${python.sitePackages}" ];
