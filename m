From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-dbbackup: 5.4.1 -> 5.4.2
Date: Tue, 01 Dec 2026 03:04:08 +0000
Message-ID: <595919.patch.0655409f8587@nixpkgs.nixlore.dev>
In-Reply-To: <595919@nixpkgs.nixlore.dev>
References: <595919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595919/commits/0655409f85879b9765437cb4fc682c3afea86585
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-dbbackup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-dbbackup/default.nix b/pkgs/development/python-modules/django-dbbackup/default.nix
index 3bf37fa68f47..11a4482287ed 100644
--- a/pkgs/development/python-modules/django-dbbackup/default.nix
+++ b/pkgs/development/python-modules/django-dbbackup/default.nix
@@ -14,14 +14,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-dbbackup";
-  version = "5.4.1";
+  version = "5.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Archmonger";
     repo = "django-dbbackup";
     tag = finalAttrs.version;
-    hash = "sha256-iW+KR5Q7V58FxI7qg0sytN8ZKtw/daGmdH67Lkldw3A=";
+    hash = "sha256-ew98eIJqM6a3Jrciq00WRa5AZG/8lP7gCRowzzlBcD0=";
   };
 
   build-system = [ hatchling ];
