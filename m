From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] pretalx.plugins.pages: 1.7.0-unstable-2025-10-10 -> 1.8.0
Date: Thu, 04 Dec 2025 01:08:28 +0000
Message-ID: <467674.patch.a7d9d0b61401@nixpkgs.nixlore.dev>
In-Reply-To: <467674@nixpkgs.nixlore.dev>
References: <467674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467674/commits/a7d9d0b61401d33889e745ac937d782950b16d63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretalx/pretalx-pages/compare/v1.7.0-unstable-2025-10-10...v1.8.0
(cherry picked from commit 4b767f5d3d04c894db09b6b6a39066634af9eaac)
---
 pkgs/by-name/pr/pretalx/plugins/pages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/pretalx/plugins/pages.nix b/pkgs/by-name/pr/pretalx/plugins/pages.nix
index 20ac7ccbae9d..39df7b787153 100644
--- a/pkgs/by-name/pr/pretalx/plugins/pages.nix
+++ b/pkgs/by-name/pr/pretalx/plugins/pages.nix
@@ -5,16 +5,16 @@
   setuptools,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "pretalx-pages";
-  version = "1.7.0-unstable-2025-10-10";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretalx";
     repo = "pretalx-pages";
-    rev = "58cfe9b227a5cf5597c30285500546d2d3d84b8a";
-    hash = "sha256-kfGdb7vcUvK4yXqJd1XftTNWPLvjE4zrZSy4xgrmkMg=";
+    tag = "v${version}";
+    hash = "sha256-iRmDYjq08UkA/2pyUUK/DUuNbLNn/KSNQGiU1o1gTWw=";
   };
 
   build-system = [ setuptools ];
