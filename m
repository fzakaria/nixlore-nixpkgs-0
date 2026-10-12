From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-tenants: 3.14.0 -> 4.1.3
Date: Mon, 12 Oct 2026 21:22:45 +0000
Message-ID: <573379.patch.46c398987109@nixpkgs.nixlore.dev>
In-Reply-To: <573379@nixpkgs.nixlore.dev>
References: <573379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573379/commits/46c3989871090294ee4d4e7729d456232ed73a61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-tenants/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-tenants/default.nix b/pkgs/development/python-modules/django-tenants/default.nix
index ee702b8bbdb4..9214e8b514f7 100644
--- a/pkgs/development/python-modules/django-tenants/default.nix
+++ b/pkgs/development/python-modules/django-tenants/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-tenants";
-  version = "3.14.0";
+  version = "4.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-tenants";
     repo = "django-tenants";
     tag = "v${version}";
-    hash = "sha256-3A4ClGinyN1t5bt441BVZncpw9Ie7b81M/5Tfsbz4kw=";
+    hash = "sha256-zDUKUtUGFZFied5RlPt+GdEIkKD2f9Nl7z1TtoVKRc0=";
   };
 
   build-system = [ setuptools ];
