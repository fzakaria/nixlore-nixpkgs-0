From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildstream: Add `changelog` field to `meta` attrset
Date: Fri, 18 Sep 2026 22:28:40 +0000
Message-ID: <564734.patch.14c9308e93bf@nixpkgs.nixlore.dev>
In-Reply-To: <564734@nixpkgs.nixlore.dev>
References: <564734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564734/commits/14c9308e93bfdbbb1320914a341f29e296acf3f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c9e8b5f68469f28adb1fba71b7a9af16934901e3)
---
 pkgs/by-name/bu/buildstream/package.nix                         | 1 +
 pkgs/development/python-modules/buildstream-plugins/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
index 350f92829371..43f55b73362e 100644
--- a/pkgs/by-name/bu/buildstream/package.nix
+++ b/pkgs/by-name/bu/buildstream/package.nix
@@ -124,6 +124,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   meta = {
+    changelog = "https://github.com/apache/buildstream/blob/${finalAttrs.src.tag}/NEWS";
     description = "Powerful software integration tool";
     downloadPage = "https://buildstream.build/install.html";
     homepage = "https://buildstream.build";
diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
index 8aafc17dbb01..9d4c35eefcf6 100644
--- a/pkgs/development/python-modules/buildstream-plugins/default.nix
+++ b/pkgs/development/python-modules/buildstream-plugins/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   };
 
   meta = {
+    changelog = "https://github.com/apache/buildstream-plugins/releases/tag/${version}";
     description = "BuildStream plugins";
     homepage = "https://github.com/apache/buildstream-plugins";
     platforms = lib.platforms.linux;
