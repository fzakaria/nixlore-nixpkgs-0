From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-simple-history: 3.11.0 -> 3.13.0
Date: Tue, 16 Dec 2025 22:55:06 +0000
Message-ID: <471482.patch.4e2ea5adb115@nixpkgs.nixlore.dev>
In-Reply-To: <471482@nixpkgs.nixlore.dev>
References: <471482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471482/commits/4e2ea5adb1150aa7b2df7c3cf64ad7a5af0e1baf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-simple-history/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
index 2c2c7e05cc40..1062065e9ce9 100644
--- a/pkgs/development/python-modules/django-simple-history/default.nix
+++ b/pkgs/development/python-modules/django-simple-history/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "django-simple-history";
-  version = "3.11.0";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-simple-history";
     tag = version;
-    hash = "sha256-pTWorV++YSr/oIdcShrJTBUFfn5ekJ29rNn6ltDhN5Q=";
+    hash = "sha256-5hYpA2ZRJVCbl47QCZY9TMB6QAFC4k7m/Y81Z2VWsf4=";
   };
 
   build-system = [
