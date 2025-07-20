From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop arjix
Date: Sun, 20 Jul 2025 13:26:14 +0000
Message-ID: <426929.patch.d5bd1419fe71@nixpkgs.nixlore.dev>
In-Reply-To: <426929@nixpkgs.nixlore.dev>
References: <426929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426929/commits/d5bd1419fe7157e73cdd5b5baead1cb649c6a8aa
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last activity on GitHub was 2021.
---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/by-name/ne/nengo-gui/package.nix             | 2 +-
 pkgs/development/python-modules/nengo/default.nix | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2ca9edb79453..c4affc5141c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2059,12 +2059,6 @@
     githubId = 10400299;
     name = "Arjan Schrijver";
   };
-  arjix = {
-    email = "arjix@protonmail.com";
-    github = "arjix";
-    githubId = 62168569;
-    name = "arjix";
-  };
   arkivm = {
     email = "vikram186@gmail.com";
     github = "arkivm";
diff --git a/pkgs/by-name/ne/nengo-gui/package.nix b/pkgs/by-name/ne/nengo-gui/package.nix
index 21ced9321462..d7b2418a189c 100644
--- a/pkgs/by-name/ne/nengo-gui/package.nix
+++ b/pkgs/by-name/ne/nengo-gui/package.nix
@@ -26,6 +26,6 @@ python3Packages.buildPythonPackage rec {
     description = "Nengo interactive visualizer";
     homepage = "https://nengo.ai/";
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ arjix ];
+    maintainers = with maintainers; [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nengo/default.nix b/pkgs/development/python-modules/nengo/default.nix
index 2b0b65637704..010c287e5a1b 100644
--- a/pkgs/development/python-modules/nengo/default.nix
+++ b/pkgs/development/python-modules/nengo/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     description = "Python library for creating and simulating large-scale brain models";
     homepage = "https://nengo.ai/";
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ arjix ];
+    maintainers = with maintainers; [ ];
   };
 }
