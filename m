From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rstcheck: 6.3.0 -> 6.3.1
Date: Wed, 11 Nov 2026 09:42:26 +0000
Message-ID: <586640.patch.16953219109f@nixpkgs.nixlore.dev>
In-Reply-To: <586640@nixpkgs.nixlore.dev>
References: <586640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586640/commits/16953219109fa9d0c22dd870d5a311589ff19a88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rstcheck/rstcheck/compare/v6.3.0...v6.3.1

Changelog: https://github.com/rstcheck/rstcheck/blob/v6.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/rstcheck/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rstcheck/default.nix b/pkgs/development/python-modules/rstcheck/default.nix
index be4d5f435377..ab756e19241b 100644
--- a/pkgs/development/python-modules/rstcheck/default.nix
+++ b/pkgs/development/python-modules/rstcheck/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "rstcheck";
-  version = "6.3.0";
+  version = "6.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rstcheck";
     repo = "rstcheck";
     tag = "v${version}";
-    hash = "sha256-EjTJ4QukFGfiWCzwv3p8xOi6mib7+8gQCpVb4GGEqh4=";
+    hash = "sha256-DvVTgzoLohVmnaLY9UYVILCXL7O474m5m7djvlYPRqE=";
   };
 
   build-system = [
