From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-allauth: 65.19.0 -> 65.19.1
Date: Mon, 17 Aug 2026 06:34:21 +0000
Message-ID: <553537.patch.68ba6eea1f4b@nixpkgs.nixlore.dev>
In-Reply-To: <553537@nixpkgs.nixlore.dev>
References: <553537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553537/commits/68ba6eea1f4bf5ee0cbcb037a30d06c8be9f03a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-allauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 3d2a422dc75e..274134e4a461 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "django-allauth";
-  version = "65.19.0";
+  version = "65.19.1";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "allauth";
     repo = "django-allauth";
     tag = version;
-    hash = "sha256-G34e0mz+VzLjsihuDUiP8zHEq7GFN99XStU9u3Ti0v0=";
+    hash = "sha256-7DLbP2ffr/Ek9KsmBPUzXiuSvZZBhmgs+ULd834aRS4=";
   };
 
   nativeBuildInputs = [ gettext ];
