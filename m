From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.python-mystrom: 2.5.0 -> 2.6.0
Date: Thu, 25 Dec 2025 14:51:51 +0000
Message-ID: <474127.patch.cbb58574c22d@nixpkgs.nixlore.dev>
In-Reply-To: <474127@nixpkgs.nixlore.dev>
References: <474127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474127/commits/cbb58574c22d3a53b5028e08bd3378e4365937f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-mystrom/compare/2.5.0...2.6.0

Changelog: https://github.com/home-assistant-ecosystem/python-mystrom/releases/tag/2.6.0
---
 pkgs/development/python-modules/python-mystrom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-mystrom/default.nix b/pkgs/development/python-modules/python-mystrom/default.nix
index 0a17aa21498e..823c9a7d6b9a 100644
--- a/pkgs/development/python-modules/python-mystrom/default.nix
+++ b/pkgs/development/python-modules/python-mystrom/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-mystrom";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-mystrom";
     tag = version;
-    hash = "sha256-G3LbaEF7e61woa1Y3J1OmR0krIfjk2t6nX13lil+4G0=";
+    hash = "sha256-EXYBrOgpbOSGsNGqNKHBPam0/Gn050q+CjyAN7KJ7O8=";
   };
 
   build-system = [ poetry-core ];
