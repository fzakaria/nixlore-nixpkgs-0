From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.django-vtasks: 2.1.2 -> 3.1.0
Date: Fri, 14 Aug 2026 00:48:55 +0000
Message-ID: <552485.patch.8387929bc869@nixpkgs.nixlore.dev>
In-Reply-To: <552485@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485/commits/8387929bc869831c16f8f1e730c0de6a5b81e553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/django-vtasks/-/compare/v2.1.2...v3.1.0

Changelog: https://gitlab.com/glitchtip/django-vtasks/-/releases/v3.0.0
Changelog: https://gitlab.com/glitchtip/django-vtasks/-/releases/v3.1.0
---
 pkgs/development/python-modules/django-vtasks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-vtasks/default.nix b/pkgs/development/python-modules/django-vtasks/default.nix
index f582ae5992e9..8fd95cd6ffd8 100644
--- a/pkgs/development/python-modules/django-vtasks/default.nix
+++ b/pkgs/development/python-modules/django-vtasks/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "django-vtasks";
-  version = "2.1.2";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vtasks";
     tag = "v${version}";
-    hash = "sha256-L2desiA5ZSdW6KcWuJ4UmtqDVuvAFeRplLgJex7inVM=";
+    hash = "sha256-Ny6dgW8XOpBsGi4wdxVGGFYH9ZQxtKKdRa0LHxlJMrU=";
   };
 
   postPatch = ''
