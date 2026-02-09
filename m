From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-pydantic-field: 0.5.1 -> 0.5.2
Date: Mon, 09 Feb 2026 16:37:54 +0000
Message-ID: <488787.patch.075f05f4d1c6@nixpkgs.nixlore.dev>
In-Reply-To: <488787@nixpkgs.nixlore.dev>
References: <488787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488787/commits/075f05f4d1c6e6b69a7c6f280f29f05eeda94984
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/surenkov/django-pydantic-field/compare/v0.5.1...v0.5.2

Changelog: https://github.com/surenkov/django-pydantic-field/releases/tag/v0.5.2
---
 .../python-modules/django-pydantic-field/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-pydantic-field/default.nix b/pkgs/development/python-modules/django-pydantic-field/default.nix
index f14f68ce71f3..124b6b8e9bda 100644
--- a/pkgs/development/python-modules/django-pydantic-field/default.nix
+++ b/pkgs/development/python-modules/django-pydantic-field/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "django-pydantic-field";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "surenkov";
     repo = "django-pydantic-field";
     tag = "v${version}";
-    hash = "sha256-ip8izfITsf15GaukXr8N4DcErq22LJzM7nlGBhfLkpU=";
+    hash = "sha256-BqQurRjtA9AxvagmMIt+QjKKVdyFo+LVgn/vYS6+Ayc=";
   };
 
   postPatch = ''
