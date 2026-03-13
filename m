From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-user-sessions: 2.0.0 -> 3.0.3
Date: Fri, 13 Mar 2026 01:01:39 +0000
Message-ID: <499428.patch.2067b02a3e0f@nixpkgs.nixlore.dev>
In-Reply-To: <499428@nixpkgs.nixlore.dev>
References: <499428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499428/commits/2067b02a3e0f90f63652e1d064d4f22995d614a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-user-sessions/default.nix        | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-user-sessions/default.nix b/pkgs/development/python-modules/django-user-sessions/default.nix
index 3f48bb38865c..3c679e54c725 100644
--- a/pkgs/development/python-modules/django-user-sessions/default.nix
+++ b/pkgs/development/python-modules/django-user-sessions/default.nix
@@ -4,22 +4,19 @@
   setuptools-scm,
   lib,
   django,
-  pythonOlder,
 }:
 buildPythonPackage rec {
   pname = "django-user-sessions";
-  version = "2.0.0";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-user-sessions";
     tag = version;
-    hash = "sha256-Wexy6G2pZ8LTnqtJkBZIePV7qhQW8gu/mKiQfZtgf/o=";
+    hash = "sha256-vHLeEmlVil1iJi+YkxL5c04Vq/b5b43tjC2ZcjH4/Ys=";
   };
 
-  disabled = pythonOlder "3.7";
-
   dependencies = [
     django
   ];
