From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-flags: 5.2.0 -> 5.3.0
Date: Wed, 25 Nov 2026 06:53:10 +0000
Message-ID: <592861.patch.616cb2b5dbbe@nixpkgs.nixlore.dev>
In-Reply-To: <592861@nixpkgs.nixlore.dev>
References: <592861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592861/commits/616cb2b5dbbe3dddbe09d078a25b81687dc8e8e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-flags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-flags/default.nix b/pkgs/development/python-modules/django-flags/default.nix
index e79dfd43e492..aa113c8808b8 100644
--- a/pkgs/development/python-modules/django-flags/default.nix
+++ b/pkgs/development/python-modules/django-flags/default.nix
@@ -11,14 +11,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-flags";
-  version = "5.2.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cfpb";
     repo = "django-flags";
     tag = finalAttrs.version;
-    hash = "sha256-4UOueNXfDouTqpLpG391zcGHTTJ8GfznYmEl33YKdv8=";
+    hash = "sha256-vhzjP0HN/ifDHo6S1eLcZdgxDHsWDX1qyzFKTQi1MTk=";
   };
 
   build-system = [
