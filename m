From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] python3Packages.strawberry-django: 0.57.1 -> 0.60.0
Date: Sun, 10 Aug 2025 09:16:38 +0000
Message-ID: <432472.patch.d225eb6e9778@nixpkgs.nixlore.dev>
In-Reply-To: <432472@nixpkgs.nixlore.dev>
References: <432472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432472/commits/d225eb6e97785feac00d346e82c53e85c8b9afa1
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 938b35714588707a655771ad2e1718089abbfb6c)
---
 .../python-modules/strawberry-django/default.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-django/default.nix b/pkgs/development/python-modules/strawberry-django/default.nix
index 5e05936334f6..5f4dddff4a8e 100644
--- a/pkgs/development/python-modules/strawberry-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-django/default.nix
@@ -19,6 +19,7 @@
   # check inputs
   pytestCheckHook,
   django-guardian,
+  django-model-utils,
   django-mptt,
   django-polymorphic,
   django-tree-queries,
@@ -33,14 +34,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-django";
-  version = "0.57.1";
+  version = "0.60.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = "v${version}";
-    hash = "sha256-nwqb9AVNQNIRdjYcutTaI3YfwuMDLP4mUirSXFq+WnI=";
+    hash = "sha256-mMI/tPdt9XK6Lz7VmI3uDxcCjIuidUeGHjG+6AQLoeQ=";
   };
 
   build-system = [
@@ -63,6 +64,7 @@ buildPythonPackage rec {
     pytestCheckHook
 
     django-guardian
+    django-model-utils
     django-mptt
     django-polymorphic
     django-tree-queries
