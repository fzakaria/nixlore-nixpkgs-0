From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.altgraph: 0.17.4 -> 0.17.5
Date: Mon, 24 Nov 2025 23:24:55 +0000
Message-ID: <464735.patch.e4b89da1bc0c@nixpkgs.nixlore.dev>
In-Reply-To: <464735@nixpkgs.nixlore.dev>
References: <464735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464735/commits/e4b89da1bc0cffeb03fdf68cfa7b8dbd0e00d9a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/altgraph/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/altgraph/default.nix b/pkgs/development/python-modules/altgraph/default.nix
index 7c8d02bdf615..441c1b99b722 100644
--- a/pkgs/development/python-modules/altgraph/default.nix
+++ b/pkgs/development/python-modules/altgraph/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "altgraph";
-  version = "0.17.4";
+  version = "0.17.5";
 
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-G1r7uY9sTcrbLirmq5+plLu4wddfT6ltNA+UN65FRAY=";
+    hash = "sha256-yHs5XdEvq96cmVc6l0nWfajSnvneASXH9TZpm0qbyec=";
   };
 
   dependencies = [
