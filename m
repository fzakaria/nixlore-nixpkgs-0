From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edir: 2.31 -> 2.32
Date: Tue, 23 Sep 2025 15:32:31 +0000
Message-ID: <445567.patch.0e54251d3d64@nixpkgs.nixlore.dev>
In-Reply-To: <445567@nixpkgs.nixlore.dev>
References: <445567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445567/commits/0e54251d3d64b763695bfbfab9c72d6319445ab6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edir/package.nix b/pkgs/by-name/ed/edir/package.nix
index 6a1c5ca70faf..4f10833b06f7 100644
--- a/pkgs/by-name/ed/edir/package.nix
+++ b/pkgs/by-name/ed/edir/package.nix
@@ -6,12 +6,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "edir";
-  version = "2.31";
+  version = "2.32";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HcM++zmw+pW1ugmd/Dtz30V2Ew66t840cXPjAIRUlbo=";
+    hash = "sha256-E9zb7Y4KNQ/gw+TkpRVMUHMPlY1ImQAb0P8G/OFgMwM=";
   };
 
   nativeBuildInputs = with python3Packages; [
