From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-vite: 3.1.0 -> 3.2.0
Date: Tue, 22 Sep 2026 17:59:32 +0000
Message-ID: <565957.patch.92763c0f56c0@nixpkgs.nixlore.dev>
In-Reply-To: <565957@nixpkgs.nixlore.dev>
References: <565957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565957/commits/92763c0f56c03a033f63b1b2187b89a157dfe544
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-vite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-vite/default.nix b/pkgs/development/python-modules/django-vite/default.nix
index 539a0f4d235d..3762aaa5b678 100644
--- a/pkgs/development/python-modules/django-vite/default.nix
+++ b/pkgs/development/python-modules/django-vite/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "django-vite";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "MrBin99";
     repo = "django-vite";
     tag = version;
-    hash = "sha256-S5DpU0Sw0TOY1SNici6djeTrvg4gehH/a2UCzju1e/s=";
+    hash = "sha256-uC8Q0SA6V5Dhy5P5CzDlkC145stY3MabNsrrWVM934I=";
   };
 
   propagatedBuildInputs = [ django ];
