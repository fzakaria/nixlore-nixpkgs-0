From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python3Packages.pypdf: 6.15.0 -> 6.16.2
Date: Mon, 02 Nov 2026 23:53:19 +0000
Message-ID: <582473.patch.468df4fa8b6c@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473/commits/468df4fa8b6c2d1530dfadd656124d171d987417
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.15.0...6.16.2

Changelog: https://github.com/py-pdf/pypdf/blob/6.16.2/CHANGELOG.md
(cherry picked from commit f072a8a65d901b6b2bbc71024680d39f6307a71b)
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 4c8cb142a090..0cc4832e1908 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "pypdf";
-  version = "6.15.0";
+  version = "6.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     tag = version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-e39xclCnXlX4oagx4TnFCf99VKdJZeM2Kc3set1KXuo=";
+    hash = "sha256-SgEYnhScwvWy8J7Wxp0TdGZkX++99cUs8E7+7su1zcg=";
   };
 
   outputs = [
