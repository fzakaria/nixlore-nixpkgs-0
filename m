From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.django-organizations: 2.6.0 -> 2.7.0
Date: Tue, 10 Nov 2026 02:03:58 +0000
Message-ID: <585863.patch.e4c7aea0c074@nixpkgs.nixlore.dev>
In-Reply-To: <585863@nixpkgs.nixlore.dev>
References: <585863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585863/commits/e4c7aea0c0745b65314a1fc7d9398b1c22b30f31
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bennylope/django-organizations/compare/2.6.0...v2.7.0

Changelog: https://github.com/bennylope/django-organizations/blob/2.7.0/HISTORY.rst
---
 .../python-modules/django-organizations/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-organizations/default.nix b/pkgs/development/python-modules/django-organizations/default.nix
index 1b3d2b6f9c9e..75e498374ce6 100644
--- a/pkgs/development/python-modules/django-organizations/default.nix
+++ b/pkgs/development/python-modules/django-organizations/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "django-organizations";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bennylope";
     repo = "django-organizations";
-    tag = version;
-    hash = "sha256-MgXB2gr7tWBXpgVfxLMI0RQWwAbhXlxdzyqk7XdEsWE=";
+    tag = "v${version}";
+    hash = "sha256-q9E3Dc9Vg3OrQvzXvmz6L1SlY5Cm1wz4CkJAIR5/xA4=";
   };
 
   build-system = [ hatchling ];
