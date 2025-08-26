From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: drop chrpinedo
Date: Tue, 26 Aug 2025 10:39:11 +0000
Message-ID: <437078.patch.bfb483e7a72c@nixpkgs.nixlore.dev>
In-Reply-To: <437078@nixpkgs.nixlore.dev>
References: <437078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437078/commits/bfb483e7a72c437097311fc22e3aa8895f27e13b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub account doesn't exist anymore.
---
 maintainers/maintainer-list.nix                     | 5 -----
 pkgs/by-name/pr/pricehist/package.nix               | 1 -
 pkgs/development/python-modules/curlify/default.nix | 1 -
 3 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 388a3a8a1332..998ddb168b90 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4656,11 +4656,6 @@
     name = "Christoph Jabs";
     keys = [ { fingerprint = "47D6 1FEB CD86 F3EC D2E3  D68A 83D0 74F3 48B2 FD9D"; } ];
   };
-  chrpinedo = {
-    github = "chrpinedo";
-    githubId = 2324630;
-    name = "Christian Pinedo";
-  };
   chuahou = {
     email = "human+github@chuahou.dev";
     github = "chuahou";
diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index 16a5c29fc227..00ed59849993 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -38,6 +38,5 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://gitlab.com/chrisberkhout/pricehist";
     license = lib.licenses.mit;
     mainProgram = "pricehist";
-    maintainers = with lib.maintainers; [ chrpinedo ];
   };
 }
diff --git a/pkgs/development/python-modules/curlify/default.nix b/pkgs/development/python-modules/curlify/default.nix
index 8dfec8890269..7e1500b72d37 100644
--- a/pkgs/development/python-modules/curlify/default.nix
+++ b/pkgs/development/python-modules/curlify/default.nix
@@ -23,6 +23,5 @@ buildPythonPackage {
     description = "Convert python requests request object to cURL command";
     homepage = "https://github.com/ofw/curlify";
     license = licenses.mit;
-    maintainers = with maintainers; [ chrpinedo ];
   };
 }
