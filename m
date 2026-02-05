From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.django-types: 0.24.0 -> 0.25.0
Date: Thu, 05 Feb 2026 16:51:54 +0000
Message-ID: <487343.patch.2a94b6f4a7e2@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/2a94b6f4a7e250dd21897e90f769c396d3aea42e
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-types/default.nix b/pkgs/development/python-modules/django-types/default.nix
index 42b69b064729..00fc82276eee 100644
--- a/pkgs/development/python-modules/django-types/default.nix
+++ b/pkgs/development/python-modules/django-types/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-types";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "django_types";
     inherit (finalAttrs) version;
-    hash = "sha256-r5A96Lnuljt1lEWaeiDLjqqrF2risyROyqCJ4MVwsNE=";
+    hash = "sha256-kD3hkhTzTiz6IG72Xj4zuTC7ltXNErf+0eyXYJOXSdE=";
   };
 
   build-system = [ hatchling ];
