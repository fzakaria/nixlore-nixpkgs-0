From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adpathfinder: 1.2.0 -> 1.2.1
Date: Tue, 01 Dec 2026 08:11:56 +0000
Message-ID: <596004.patch.860f6617b90b@nixpkgs.nixlore.dev>
In-Reply-To: <596004@nixpkgs.nixlore.dev>
References: <596004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596004/commits/860f6617b90b4540a2ada2a8b2d06ec0bb105ed2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NetSPI/AD-PathFinder/compare/v1.2.0...v1.2.1

Changelog: https://github.com/NetSPI/AD-PathFinder/releases/tag/v1.2.1
---
 pkgs/by-name/ad/adpathfinder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adpathfinder/package.nix b/pkgs/by-name/ad/adpathfinder/package.nix
index 97f6d093b074..0053ac795eca 100644
--- a/pkgs/by-name/ad/adpathfinder/package.nix
+++ b/pkgs/by-name/ad/adpathfinder/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "adpathfinder";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NetSPI";
     repo = "AD-PathFinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UZMULUs/0zm7iU7nh5E3z1oKHRMmUG6pYsYudNWaL/E=";
+    hash = "sha256-n0lxt3KGgrUXiP/wWLou5HxuLCx+m51gECtqOy43Ssg=";
   };
 
   build-system = with python3Packages; [ setuptools ];
