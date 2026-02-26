From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hdfury: 1.5.0 -> 1.6.0
Date: Thu, 26 Feb 2026 08:08:04 +0000
Message-ID: <494280.patch.301b4c82a5e1@nixpkgs.nixlore.dev>
In-Reply-To: <494280@nixpkgs.nixlore.dev>
References: <494280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494280/commits/301b4c82a5e1a905ea8031e8ecfb83f0ed6b536c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/glenndehaan/python-hdfury/compare/1.5.0...1.6.0

Changelog: https://github.com/glenndehaan/python-hdfury/releases/tag/1.6.0
---
 pkgs/development/python-modules/hdfury/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hdfury/default.nix b/pkgs/development/python-modules/hdfury/default.nix
index a656d8124a52..c9e621f04026 100644
--- a/pkgs/development/python-modules/hdfury/default.nix
+++ b/pkgs/development/python-modules/hdfury/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hdfury";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glenndehaan";
     repo = "python-hdfury";
     tag = finalAttrs.version;
-    hash = "sha256-UVJgmCwsvtx/Zq2qqTI8E1DmC4ayoWWI7duaommUQ2I=";
+    hash = "sha256-ndJpxFebSsfXQ1aUe20Ajbgks3gA3KXo8kY5FaJ/BW0=";
   };
 
   build-system = [ hatchling ];
