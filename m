From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cython: 3.2.5 -> 3.2.8
Date: Mon, 06 Jul 2026 20:35:01 +0000
Message-ID: <539069.patch.8bc5fb9ca655@nixpkgs.nixlore.dev>
In-Reply-To: <539069@nixpkgs.nixlore.dev>
References: <539069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539069/commits/8bc5fb9ca655969a733ae565aa429c8da0e49783
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/cython/cython/blob/3.2.8/CHANGES.rst

diff: https://github.com/cython/cython/compare/3.2.5...3.2.8
---
 pkgs/development/python-modules/cython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 34e82fb9f352..7d295c7fd836 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "cython";
-  version = "3.2.5";
+  version = "3.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cython";
     repo = "cython";
     tag = version;
-    hash = "sha256-wes7UFSWW00tKTmp3Aqk0jDpMMRVHRIhonC6CD7pwB4=";
+    hash = "sha256-RRB/PjL3DIaJcwA9W5T01XllcYNBcyfBdlA2DCwumgA=";
   };
 
   build-system = [
