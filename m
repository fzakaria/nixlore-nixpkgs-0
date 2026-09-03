From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyopensprinkler: 0.7.19 -> 0.7.22
Date: Thu, 03 Sep 2026 16:55:44 +0000
Message-ID: <559596.patch.ba141c9b452e@nixpkgs.nixlore.dev>
In-Reply-To: <559596@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596/commits/ba141c9b452edee01584c031155a33450c9d4c06
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinteo/py-opensprinkler/compare/0.7.19...0.7.22

Changelog: https://github.com/vinteo/py-opensprinkler/releases/tag/0.7.22
---
 pkgs/development/python-modules/pyopensprinkler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index 3be77c1dcfce..aefb1b3e7064 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyopensprinkler";
-  version = "0.7.19";
+  version = "0.7.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "py-opensprinkler";
     rev = version;
-    hash = "sha256-1WbGHn2GyZPqnCVdcqPCorGdTQvLyRK4cw6sobhawJ0=";
+    hash = "sha256-jH/zZJxKdSFWlYDyLjI2UZFKx5WebNqWgnk2JeS1D0Y=";
   };
 
   build-system = [ setuptools ];
