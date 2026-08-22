From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-leaflet: 0.33.0 -> 0.34.0
Date: Sat, 22 Aug 2026 21:35:20 +0000
Message-ID: <555515.patch.8c19c889a403@nixpkgs.nixlore.dev>
In-Reply-To: <555515@nixpkgs.nixlore.dev>
References: <555515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555515/commits/8c19c889a403002340f7e8b6cdcfdd774d2c9166
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-leaflet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-leaflet/default.nix b/pkgs/development/python-modules/django-leaflet/default.nix
index 4aa698bc448a..a43c5f6ae9d6 100644
--- a/pkgs/development/python-modules/django-leaflet/default.nix
+++ b/pkgs/development/python-modules/django-leaflet/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "django-leaflet";
-  version = "0.33.0";
+  version = "0.34.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "django_leaflet";
     inherit version;
-    hash = "sha256-tRxx5xee7ZlhSE39V7h70ezjsf977k37f01XAiBrLso=";
+    hash = "sha256-gzbnKnu/8LNjBUmC8CrB16O8srL6S8oyYBTd3q63xRU=";
   };
 
   build-system = [ setuptools ];
