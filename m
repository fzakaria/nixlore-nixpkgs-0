From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.extract-msg: relax dependency to beautifulsoup4
Date: Mon, 12 Jan 2026 08:19:42 +0000
Message-ID: <479278.patch.6ef3d6bd2347@nixpkgs.nixlore.dev>
In-Reply-To: <479278@nixpkgs.nixlore.dev>
References: <479278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479278/commits/6ef3d6bd23479ebf614b267360e417e518f0ecbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1ffda6174189c15bb85db7ef003bff5904da7b0)
---
 pkgs/development/python-modules/extract-msg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/extract-msg/default.nix b/pkgs/development/python-modules/extract-msg/default.nix
index 89f5e3ed885b..9e0c70b6f3ba 100644
--- a/pkgs/development/python-modules/extract-msg/default.nix
+++ b/pkgs/development/python-modules/extract-msg/default.nix
@@ -29,6 +29,7 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
+    "beautifulsoup4"
     "olefile"
     "red-black-tree-mod"
   ];
