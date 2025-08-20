From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-pghistory: 3.7.0 -> 3.8.0
Date: Wed, 20 Aug 2025 12:32:15 +0000
Message-ID: <435250.patch.fdd929f8290b@nixpkgs.nixlore.dev>
In-Reply-To: <435250@nixpkgs.nixlore.dev>
References: <435250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435250/commits/fdd929f8290b6793d97c21c4ccd317bd92e86324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-pghistory/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-pghistory/default.nix b/pkgs/development/python-modules/django-pghistory/default.nix
index 34d2d4c5ec63..c62a23a38d4d 100644
--- a/pkgs/development/python-modules/django-pghistory/default.nix
+++ b/pkgs/development/python-modules/django-pghistory/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-pghistory";
-  version = "3.7.0";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Opus10";
     repo = "django-pghistory";
-    tag = "${version}";
-    hash = "sha256-HXnljqbLNnKqueDNDTEhKHNkm5FcQGsA54mdnk3rYNI=";
+    tag = version;
+    hash = "sha256-+8Irib0pAxu4rMKhMK3vdY5wIt7w7XlDKerz95XIMnE=";
   };
 
   build-system = [
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pghistory" ];
 
   meta = {
-    changelog = "https://github.com/Opus10/django-pghistory/releases/tag/${version}";
+    changelog = "https://github.com/Opus10/django-pghistory/releases/tag/${src.tag}";
     description = "History tracking for Django and Postgres";
     homepage = "https://django-pghistory.readthedocs.io";
     maintainers = with lib.maintainers; [ pyrox0 ];
