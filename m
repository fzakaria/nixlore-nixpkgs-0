From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.daphne: 4.2.1 -> 4.2.2
Date: Wed, 10 Jun 2026 18:40:36 +0000
Message-ID: <530466.patch.cac83a462b5f@nixpkgs.nixlore.dev>
In-Reply-To: <530466@nixpkgs.nixlore.dev>
References: <530466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530466/commits/cac83a462b5f5d4f1fd1a6447e736cf55bc314da
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/django/daphne/compare/4.2.1...4.2.2

Changelog: https://github.com/django/daphne/blob/4.2.2/CHANGELOG.txt
(cherry picked from commit b5ea3e78d17981ef36aab5888ae6ba336f5dc068)
---
 pkgs/development/python-modules/daphne/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daphne/default.nix b/pkgs/development/python-modules/daphne/default.nix
index 103bbccaf828..45b39f8e63fe 100644
--- a/pkgs/development/python-modules/daphne/default.nix
+++ b/pkgs/development/python-modules/daphne/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "daphne";
-  version = "4.2.1";
+  version = "4.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django";
     repo = "daphne";
     tag = version;
-    hash = "sha256-MPlvXcg7bBF1yaphjjMtnGsGpp6ca5GsgmXONw/V9Do=";
+    hash = "sha256-i0BwZCpMZW6WXK94FSvlEheXHUzXviCBEew6AbkLkpk=";
   };
 
   build-system = [ setuptools ];
