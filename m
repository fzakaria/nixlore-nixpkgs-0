From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-appconf: 1.1.0 -> 1.2.0
Date: Tue, 11 Nov 2025 08:25:33 +0000
Message-ID: <460604.patch.e16b7a7b39f5@nixpkgs.nixlore.dev>
In-Reply-To: <460604@nixpkgs.nixlore.dev>
References: <460604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460604/commits/e16b7a7b39f5fbd8829cfebdb0f0cf18252453d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-appconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-appconf/default.nix b/pkgs/development/python-modules/django-appconf/default.nix
index 8812b5dd5333..d760900fae4b 100644
--- a/pkgs/development/python-modules/django-appconf/default.nix
+++ b/pkgs/development/python-modules/django-appconf/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "django-appconf";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "django-compressor";
     repo = "django-appconf";
     tag = "v${version}";
-    hash = "sha256-raK3Q+6cDSOiK5vrgZG65qDUiFOrRhDKxsPOQv/lz8w=";
+    hash = "sha256-kpytEpvibnumkQGfHBDKA0GzSB0R8o0g0f51Rv6KEhA=";
   };
 
   build-system = [ setuptools ];
