From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.id: 1.5.0 -> 1.6.1
Date: Sun, 08 Feb 2026 20:09:24 +0000
Message-ID: <488438.patch.fed9e6d37a26@nixpkgs.nixlore.dev>
In-Reply-To: <488438@nixpkgs.nixlore.dev>
References: <488438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488438/commits/fed9e6d37a266bb1d31612e8d3adfed1575f5c01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/di/id/compare/v1.5.0...v1.6.1

Changelog: https://github.com/di/id/blob/1.6.1/CHANGELOG.md
---
 pkgs/development/python-modules/id/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/id/default.nix b/pkgs/development/python-modules/id/default.nix
index 420176e524d0..414d1430c287 100644
--- a/pkgs/development/python-modules/id/default.nix
+++ b/pkgs/development/python-modules/id/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "id";
-  version = "1.5.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "di";
     repo = "id";
     tag = "v${version}";
-    hash = "sha256-6Vkbs/i1roAtPGwLxdM+XKDrMTo0+NfVpAUpw6GPg9U=";
+    hash = "sha256-qO9zUjJ2ATpulFANJw7XJexIs71XXMuEB8C0acoDnxI=";
   };
 
   build-system = [ flit-core ];
