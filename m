From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-i18nfield: 1.11.0 -> 1.12.0
Date: Thu, 12 Nov 2026 14:35:32 +0000
Message-ID: <587219.patch.b8991e8ac814@nixpkgs.nixlore.dev>
In-Reply-To: <587219@nixpkgs.nixlore.dev>
References: <587219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587219/commits/b8991e8ac814a9cdd740730989c1302f875abfcb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-i18nfield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-i18nfield/default.nix b/pkgs/development/python-modules/django-i18nfield/default.nix
index 679045ef76ed..a1177514fc4b 100644
--- a/pkgs/development/python-modules/django-i18nfield/default.nix
+++ b/pkgs/development/python-modules/django-i18nfield/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "django-i18nfield";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-i18nfield";
     tag = version;
-    hash = "sha256-0r4ICS8E0OFMrR7IoyiFyXBvAkQjSBb0HtEcb31f4Rw=";
+    hash = "sha256-3+nWr4UENvjzFH3E0CNl/s6uOe9ZYM4/bWcVqU0megc=";
   };
 
   build-system = [ setuptools ];
