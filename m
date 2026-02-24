From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ijson: 3.4.0.post0 -> 3.5.0
Date: Tue, 24 Feb 2026 14:16:59 +0000
Message-ID: <493678.patch.8da14d62120b@nixpkgs.nixlore.dev>
In-Reply-To: <493678@nixpkgs.nixlore.dev>
References: <493678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493678/commits/8da14d62120bbfcf9681f4ef4a0c53621708fae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ijson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ijson/default.nix b/pkgs/development/python-modules/ijson/default.nix
index 4a9a252f9b06..a5171ad9ca43 100644
--- a/pkgs/development/python-modules/ijson/default.nix
+++ b/pkgs/development/python-modules/ijson/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "ijson";
-  version = "3.4.0.post0";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mqAtxwuyRWcKbKf7pze5kq7rSJU2CYBiL35Wjb8j5B4=";
+    hash = "sha256-lGiHYHIOP1IScxs8uNMCZ/mgRfs4+zhwJU57lQQkbzE=";
   };
 
   build-system = [ setuptools ];
