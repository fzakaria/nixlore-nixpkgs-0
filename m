From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.demesdraw: 0.4.0 -> 0.4.1
Date: Mon, 06 Oct 2025 15:42:05 +0000
Message-ID: <449176.patch.11911811aba6@nixpkgs.nixlore.dev>
In-Reply-To: <449176@nixpkgs.nixlore.dev>
References: <449176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449176/commits/11911811aba69ebc5ea84a5e06799558c3db7637
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/demesdraw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/demesdraw/default.nix b/pkgs/development/python-modules/demesdraw/default.nix
index dc3b89c7e93d..36e8fcb06208 100644
--- a/pkgs/development/python-modules/demesdraw/default.nix
+++ b/pkgs/development/python-modules/demesdraw/default.nix
@@ -17,13 +17,13 @@
 
 buildPythonPackage rec {
   pname = "demesdraw";
-  version = "0.4.0";
+  version = "0.4.1";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-n7dz+kYf2yyr66TBx452W6z4qT6bT81u0J4aMAYuGCc=";
+    hash = "sha256-sPxdSXWRh6qnUKmP9g/AghOX5Ydrxv2Le2iadefQDws=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
