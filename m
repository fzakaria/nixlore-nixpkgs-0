From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.leather: 0.4.0 -> 0.4.1
Date: Mon, 22 Dec 2025 10:06:22 +0000
Message-ID: <473233.patch.2360799a3cd2@nixpkgs.nixlore.dev>
In-Reply-To: <473233@nixpkgs.nixlore.dev>
References: <473233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473233/commits/2360799a3cd27cef09b9260d79b71c2527cea334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/leather/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/leather/default.nix b/pkgs/development/python-modules/leather/default.nix
index c2ea8fe968c5..bec3ea53e10a 100644
--- a/pkgs/development/python-modules/leather/default.nix
+++ b/pkgs/development/python-modules/leather/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "leather";
-  version = "0.4.0";
+  version = "0.4.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+WS+wghvMVOmwW5wfyDLcY+BH1evEWB19MD0gFxgi5U=";
+    hash = "sha256-ZxGcKu6TvoIfB3GTvYU04pbAWzi9F02cWoDEqjHRpNM=";
   };
 
   propagatedBuildInputs = [ six ];
