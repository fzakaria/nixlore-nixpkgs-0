From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-rest-knox: 5.1.0 -> 6.0.0
Date: Mon, 16 Nov 2026 13:07:30 +0000
Message-ID: <589005.patch.8ebed3ef2e9e@nixpkgs.nixlore.dev>
In-Reply-To: <589005@nixpkgs.nixlore.dev>
References: <589005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589005/commits/8ebed3ef2e9e004728a1efd676d38de2a040c54a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-rest-knox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-rest-knox/default.nix b/pkgs/development/python-modules/django-rest-knox/default.nix
index 5620a9855a01..878f499fbe5d 100644
--- a/pkgs/development/python-modules/django-rest-knox/default.nix
+++ b/pkgs/development/python-modules/django-rest-knox/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-rest-knox";
-  version = "5.1.0";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-rest-knox";
     tag = finalAttrs.version;
-    hash = "sha256-YK2dD2QAnrgDqWy506afRnEbnla4VT8RFV4Rg0BRjEY=";
+    hash = "sha256-l5ZWm0zBCRagUuZY5IASWpgkcxpn6noPf188E7d1lFI=";
   };
 
   build-system = [ setuptools ];
