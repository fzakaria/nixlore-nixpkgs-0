From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-tables2: 2.8.0 -> 2.9.0
Date: Wed, 08 Apr 2026 01:26:21 +0000
Message-ID: <507773.patch.96a95715712f@nixpkgs.nixlore.dev>
In-Reply-To: <507773@nixpkgs.nixlore.dev>
References: <507773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507773/commits/96a95715712ff3eef63d4290e254321ac6beb4e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jieter/django-tables2/blob/v2.9.0/CHANGELOG.md
---
 pkgs/development/python-modules/django-tables2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-tables2/default.nix b/pkgs/development/python-modules/django-tables2/default.nix
index 84be33edda64..957ae24571e5 100644
--- a/pkgs/development/python-modules/django-tables2/default.nix
+++ b/pkgs/development/python-modules/django-tables2/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "django-tables2";
-  version = "2.8.0";
+  version = "2.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jieter";
     repo = "django-tables2";
     tag = "v${version}";
-    hash = "sha256-gEURC3LUBdqebd4+TAJcbgn4SpY1oTI+tg9p2GGKClE=";
+    hash = "sha256-6mN+kQi6W4GdedvbmOXiR2ON3DVKK0eE1BKL1Uxlc80=";
   };
 
   build-system = [ hatchling ];
