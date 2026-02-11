From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.hdfury: 1.4.2 -> 1.5.0
Date: Wed, 11 Feb 2026 16:18:14 +0000
Message-ID: <489454.patch.e509354f702c@nixpkgs.nixlore.dev>
In-Reply-To: <489454@nixpkgs.nixlore.dev>
References: <489454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489454/commits/e509354f702cf1e47eaad10264bb7e42711bcb1b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/glenndehaan/python-hdfury/compare/1.4.2...1.5.0

Changelog: https://github.com/glenndehaan/python-hdfury/releases/tag/1.5.0
---
 pkgs/development/python-modules/hdfury/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdfury/default.nix b/pkgs/development/python-modules/hdfury/default.nix
index 7b2d774ac81e..a656d8124a52 100644
--- a/pkgs/development/python-modules/hdfury/default.nix
+++ b/pkgs/development/python-modules/hdfury/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hdfury";
-  version = "1.4.2";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glenndehaan";
     repo = "python-hdfury";
     tag = finalAttrs.version;
-    hash = "sha256-prqaH868nC5b7+1TrVRDxCcAt4v1dyF3bQAnkQgjKx0=";
+    hash = "sha256-UVJgmCwsvtx/Zq2qqTI8E1DmC4ayoWWI7duaommUQ2I=";
   };
 
   build-system = [ hatchling ];
