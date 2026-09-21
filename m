From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amqp: 5.3.1 -> 5.4.0
Date: Mon, 21 Sep 2026 18:59:58 +0000
Message-ID: <565626.patch.44086e427324@nixpkgs.nixlore.dev>
In-Reply-To: <565626@nixpkgs.nixlore.dev>
References: <565626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565626/commits/44086e42732479051ef74f164c90fd9a23bc636d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
index 05c186c99952..e9924c95aa3c 100644
--- a/pkgs/development/python-modules/amqp/default.nix
+++ b/pkgs/development/python-modules/amqp/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "amqp";
-  version = "5.3.1";
+  version = "5.4.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zdwAxyVElSICO62Un3D/97SPCxredNFwpvEKsERzlDI=";
+    hash = "sha256-qqM5h9y2p4k5VdO09TfF1HVa3c4QCZKeY+XRjBtRoKc=";
   };
 
   propagatedBuildInputs = [ vine ];
