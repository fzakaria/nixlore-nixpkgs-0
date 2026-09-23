From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.django-valkey: pin pytest-django
Date: Wed, 23 Sep 2026 22:15:23 +0000
Message-ID: <566339.patch.ead03a0e5147@nixpkgs.nixlore.dev>
In-Reply-To: <566339@nixpkgs.nixlore.dev>
References: <566339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566339/commits/ead03a0e5147fc5a30c968ab435c6aeb54ae9a3d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-valkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-valkey/default.nix b/pkgs/development/python-modules/django-valkey/default.nix
index debe76ca11a5..b4b3c7fea2ca 100644
--- a/pkgs/development/python-modules/django-valkey/default.nix
+++ b/pkgs/development/python-modules/django-valkey/default.nix
@@ -17,7 +17,7 @@
 
   # testing
   anyio,
-  pytest-django,
+  pytest-django_4_12,
   pytest-mock,
   pytestCheckHook,
   redisTestHook,
@@ -56,7 +56,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     anyio
-    pytest-django
+    pytest-django_4_12
     pytest-mock
     pytestCheckHook
     redisTestHook # contains valkey
