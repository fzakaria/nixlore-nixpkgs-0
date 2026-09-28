From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-async-backend: clean up unused inputs
Date: Mon, 28 Sep 2026 11:57:32 +0000
Message-ID: <567847.patch.c6181fc7774c@nixpkgs.nixlore.dev>
In-Reply-To: <567847@nixpkgs.nixlore.dev>
References: <567847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567847/commits/c6181fc7774c5edb287b86f538f92158ec3eb78c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/django-async-backend/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-async-backend/default.nix b/pkgs/development/python-modules/django-async-backend/default.nix
index 404ecff96939..3935b4c6717b 100644
--- a/pkgs/development/python-modules/django-async-backend/default.nix
+++ b/pkgs/development/python-modules/django-async-backend/default.nix
@@ -8,8 +8,6 @@
   postgresqlTestHook,
   psycopg,
   psycopg-pool,
-  pytest-django,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
