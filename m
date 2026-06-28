From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pykwb: 0.0.10 -> 0.0.21
Date: Sun, 28 Jun 2026 18:08:19 +0000
Message-ID: <536391.patch.3b217131407a@nixpkgs.nixlore.dev>
In-Reply-To: <536391@nixpkgs.nixlore.dev>
References: <536391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536391/commits/3b217131407a08b1b3b016856439d0f5cc802d2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykwb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykwb/default.nix b/pkgs/development/python-modules/pykwb/default.nix
index 7ec0ba604f71..d21ead6a02c9 100644
--- a/pkgs/development/python-modules/pykwb/default.nix
+++ b/pkgs/development/python-modules/pykwb/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "pykwb";
-  version = "0.0.10";
+  version = "0.0.21";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mor2TKhq08w4HzaUaspWOMEFwJaAKjXKoNAaoZJqWPQ=";
+    hash = "sha256-53or6KOjZujOIq9yZ30Ph704I8T93AX/EoJZeVS3ihI=";
   };
 
   propagatedBuildInputs = [ pyserial ];
