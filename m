From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.amqp: 5.4.0 -> 5.4.1
Date: Tue, 13 Oct 2026 06:06:23 +0000
Message-ID: <573499.patch.d83e2f7f8362@nixpkgs.nixlore.dev>
In-Reply-To: <573499@nixpkgs.nixlore.dev>
References: <573499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573499/commits/d83e2f7f8362c08b7d71d94a3218bdfb3b763b9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
index e9924c95aa3c..4c8738b7775e 100644
--- a/pkgs/development/python-modules/amqp/default.nix
+++ b/pkgs/development/python-modules/amqp/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "amqp";
-  version = "5.4.0";
+  version = "5.4.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qqM5h9y2p4k5VdO09TfF1HVa3c4QCZKeY+XRjBtRoKc=";
+    hash = "sha256-eanAq3DnF0VmfxJ/+AZmiUpzTCYja28zFJyWSwlvCyA=";
   };
 
   propagatedBuildInputs = [ vine ];
