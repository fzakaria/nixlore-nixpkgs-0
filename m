From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-test-migrations: 1.5.0 -> 1.6.0
Date: Fri, 07 Aug 2026 06:26:54 +0000
Message-ID: <550097.patch.ff5f0152ff31@nixpkgs.nixlore.dev>
In-Reply-To: <550097@nixpkgs.nixlore.dev>
References: <550097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550097/commits/ff5f0152ff313a83f5fb61f54b347954bc07fa59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-test-migrations/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-test-migrations/default.nix b/pkgs/development/python-modules/django-test-migrations/default.nix
index 383fbb9ce89d..225b7ed5fdb0 100644
--- a/pkgs/development/python-modules/django-test-migrations/default.nix
+++ b/pkgs/development/python-modules/django-test-migrations/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-test-migrations";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wemake-services";
     repo = "django-test-migrations";
     tag = finalAttrs.version;
-    hash = "sha256-mYDGGfkLo+GMgItCje46KtXdPsedawRKXLbRnD+CC+8=";
+    hash = "sha256-xct4gtppdzNmmaEs0R37bWoXe92CI9WsRs4adkNKDBE=";
   };
 
   build-system = [
