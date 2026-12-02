From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyphen: 0.18.1 -> 0.19.0
Date: Wed, 02 Dec 2026 11:26:44 +0000
Message-ID: <596560.patch.1eb5226c9316@nixpkgs.nixlore.dev>
In-Reply-To: <596560@nixpkgs.nixlore.dev>
References: <596560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596560/commits/1eb5226c931625594dc42d15fd2b433e4b75df5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyphen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index 720e962ddcd9..b9186df34394 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyphen";
-  version = "0.18.1";
+  version = "0.19.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-265vu+TwHLIGEItDVz2FfGcQe+nQ446xsI1voiEGNKc=";
+    hash = "sha256-ayCk9utnb56ta3bMqIOhWPZ92ZsWew0Fr//MgIWwPVU=";
   };
 
   build-system = [ flit-core ];
