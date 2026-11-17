From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cassandra-driver: 3.30.1 -> 3.31.0
Date: Tue, 17 Nov 2026 00:21:11 +0000
Message-ID: <589253.patch.309bb4adfcc5@nixpkgs.nixlore.dev>
In-Reply-To: <589253@nixpkgs.nixlore.dev>
References: <589253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589253/commits/309bb4adfcc587687cb83a554493ade83873d129
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 01710024e7ba..978f656d15b5 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cassandra-driver";
-  version = "3.30.1";
+  version = "3.31.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "cassandra-python-driver";
     tag = finalAttrs.version;
-    hash = "sha256-8AfS9bdks4FLfqnlcDE4tjn5cWdD4g+v1ySLi/4hLV0=";
+    hash = "sha256-8V5ukmLReJt4BtK8YZAnw+Im+mjpOEUl7yLKQa5H7uQ=";
   };
 
   pythonRelaxDeps = [ "geomet" ];
