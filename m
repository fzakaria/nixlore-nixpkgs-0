From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nox: 2025.10.16 -> 2025.11.12
Date: Sun, 16 Nov 2025 01:13:37 +0000
Message-ID: <462104.patch.c86c7c74b33c@nixpkgs.nixlore.dev>
In-Reply-To: <462104@nixpkgs.nixlore.dev>
References: <462104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462104/commits/c86c7c74b33c8f322ae64c198ae1acbb05c34cdd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wntrblm/nox/compare/2025.10.16...2025.11.12

Changelog: https://github.com/wntrblm/nox/blob/2025.11.12/CHANGELOG.md
---
 pkgs/development/python-modules/nox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index 614c5717a237..e34ef6f7d9b1 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "nox";
-  version = "2025.10.16";
+  version = "2025.11.12";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "wntrblm";
     repo = "nox";
     tag = version;
-    hash = "sha256-oRVDGHw/0HkHLtzcSZL2Aj1uxuRS/ms66cBPDQjJ17I=";
+    hash = "sha256-GYVCM4AX18ryODx0GSm0hRwr1wdluqllsc+iEmLTl6U=";
   };
 
   build-system = [ hatchling ];
