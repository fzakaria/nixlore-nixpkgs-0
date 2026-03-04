From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pixelmatch: 0.3.0 -> 0.4.0
Date: Wed, 04 Mar 2026 04:15:28 +0000
Message-ID: <496471.patch.c58d8069a6b5@nixpkgs.nixlore.dev>
In-Reply-To: <496471@nixpkgs.nixlore.dev>
References: <496471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496471/commits/c58d8069a6b529cb8138aed2d63da52f65ffcaf6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pixelmatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
index 538135ab73a4..b498025b26d3 100644
--- a/pkgs/development/python-modules/pixelmatch/default.nix
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -13,13 +13,13 @@ let
 in
 buildPythonPackage rec {
   pname = "pixelmatch";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchgit {
     url = "https://github.com/whtsky/pixelmatch-py.git";
     tag = "v${version}";
-    hash = "sha256-xq0LT7v83YRz0baw24iDXiuUxiNPMEsiZNIewsH3JPw=";
+    hash = "sha256-tl1y8SASS8XR3ix4DLvwi5OoIs73oxYOF9Z90jPIU4o=";
     fetchLFS = true;
   };
 
