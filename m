From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-auditlog: 3.4.1 -> 3.4.2
Date: Fri, 13 Nov 2026 00:38:43 +0000
Message-ID: <587447.patch.39d76bd9c90b@nixpkgs.nixlore.dev>
In-Reply-To: <587447@nixpkgs.nixlore.dev>
References: <587447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587447/commits/39d76bd9c90be3d46ba567dd90d61c1e74118453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-auditlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-auditlog/default.nix b/pkgs/development/python-modules/django-auditlog/default.nix
index 5a7881e0a02b..ccec0f386e62 100644
--- a/pkgs/development/python-modules/django-auditlog/default.nix
+++ b/pkgs/development/python-modules/django-auditlog/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "django-auditlog";
-  version = "3.4.1";
+  version = "3.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-commons";
     repo = "django-auditlog";
     tag = "v${version}";
-    hash = "sha256-/IOzMGRR8EP/AGP7fcqwP4GeSKXPwE6NF6AZmiF1+lA=";
+    hash = "sha256-DG3eXWjc6N6+tLm6jaD0Vuf5X3kBhBaHcYs4SyI+dy4=";
   };
 
   build-system = [
