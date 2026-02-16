From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fakeredis: 2.33.0 -> 2.34.0
Date: Mon, 16 Feb 2026 22:23:36 +0000
Message-ID: <491188.patch.9654e64745f8@nixpkgs.nixlore.dev>
In-Reply-To: <491188@nixpkgs.nixlore.dev>
References: <491188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491188/commits/9654e64745f8da84df5ca2d05058ddfe4c4c6061
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fakeredis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index f2cb17ddb590..149f0cbdb900 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "fakeredis";
-  version = "2.33.0";
+  version = "2.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dsoftwareinc";
     repo = "fakeredis-py";
     tag = "v${version}";
-    hash = "sha256-uvbvrziVdoa/ip8MbZG8GcpN1FoINxUV+SDVRmg78Qs=";
+    hash = "sha256-DAOKR4HkmKd+6zUQSxhGBYKxQWRYLmzjQTJIGjAyoJA=";
   };
 
   build-system = [ hatchling ];
