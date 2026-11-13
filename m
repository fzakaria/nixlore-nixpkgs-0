From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mptt: 0.21 -> 0.21.1
Date: Fri, 13 Nov 2026 03:12:03 +0000
Message-ID: <587490.patch.ca537f1823f3@nixpkgs.nixlore.dev>
In-Reply-To: <587490@nixpkgs.nixlore.dev>
References: <587490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587490/commits/ca537f1823f3e8e0ec0a8b92d50cc3823a90ee08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mptt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
index 1ee175cc9fab..b4029300b3f9 100644
--- a/pkgs/development/python-modules/django-mptt/default.nix
+++ b/pkgs/development/python-modules/django-mptt/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-mptt";
-  version = "0.21";
+  version = "0.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-mptt";
     repo = "django-mptt";
     rev = version;
-    hash = "sha256-GdY6ISaaG8sTVEOrLGUO0dOKHgsPVDuwdUGAn0UBNNM=";
+    hash = "sha256-E5iItZ4LZA44Rft9TBNWuOCAUb2YHRyIb7D8FgoiMKQ=";
   };
 
   build-system = [ hatchling ];
