From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-allauth: 65.19.1 -> 65.19.3
Date: Sat, 05 Sep 2026 23:46:44 +0000
Message-ID: <560356.patch.8f3b0e31e74b@nixpkgs.nixlore.dev>
In-Reply-To: <560356@nixpkgs.nixlore.dev>
References: <560356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560356/commits/8f3b0e31e74b759b3ba5e86c22e99839a7dcfa23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-allauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 274134e4a461..000a243dffc7 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.19.1";
+  version = "65.19.3";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "allauth";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-7DLbP2ffr/Ek9KsmBPUzXiuSvZZBhmgs+ULd834aRS4=";
+    hash = "sha256-hTZe4OWMvTxqhgU95BXPqHCbxRnfRJ/f3gxAJWDYgHY=";
   };
 
   nativeBuildInputs = [ gettext ];
