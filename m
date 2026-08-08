From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] python3Packages.strawberry-graphql-django: remove django-mptt dependency
Date: Sat, 08 Aug 2026 22:40:09 +0000
Message-ID: <550626.patch.377a2ea04b4b@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626/commits/377a2ea04b4b32cace40bacf69a30b109cdd0415
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seems used anymore
---
 .../python-modules/strawberry-graphql-django/default.nix        | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql-django/default.nix b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
index 305a82c01bd8..b5ffc13b5fc8 100644
--- a/pkgs/development/python-modules/strawberry-graphql-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
@@ -20,7 +20,6 @@
   pytestCheckHook,
   django-guardian,
   django-model-utils,
-  django-mptt,
   django-polymorphic,
   django-tree-queries,
   factory-boy,
@@ -74,7 +73,6 @@ buildPythonPackage rec {
 
     django-guardian
     django-model-utils
-    django-mptt
     django-polymorphic
     django-tree-queries
     factory-boy
