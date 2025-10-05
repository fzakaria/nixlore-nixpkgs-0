From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.django-tables2: 2.7.1 -> 2.7.5
Date: Sun, 05 Oct 2025 11:18:07 +0000
Message-ID: <448818.patch.333ee272ed87@nixpkgs.nixlore.dev>
In-Reply-To: <448818@nixpkgs.nixlore.dev>
References: <448818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448818/commits/333ee272ed874da33a6301bcf57dcedef57ba4f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jieter/django-tables2/blob/v2.7.5/CHANGELOG.md
---
 .../development/python-modules/django-tables2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
index 3ede021e0e82..bbf25cf4020f 100644
--- a/pkgs/development/python-modules/django-tables2/default.nix
+++ b/pkgs/development/python-modules/django-tables2/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  hatchling,
 
   # dependencies
   django,
@@ -23,17 +23,17 @@
 
 buildPythonPackage rec {
   pname = "django-tables2";
-  version = "2.7.1";
+  version = "2.7.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jieter";
     repo = "django-tables2";
     tag = "v${version}";
-    hash = "sha256-DhPQM/OEd8ViEm7cLbb/KCb6bjyoqKnbGOcqkTPRRxo=";
+    hash = "sha256-Cb8XhCLqhc2Dx/5uAHnN9zTVL6/1+WekC4qTloBurzM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [ django ];
 
