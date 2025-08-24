From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-rest-polymorphic: 0.1.10 -> 0.1.9
Date: Sun, 24 Aug 2025 21:08:15 +0000
Message-ID: <436578.patch.f342b2d28dd5@nixpkgs.nixlore.dev>
In-Reply-To: <436578@nixpkgs.nixlore.dev>
References: <436578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436578/commits/f342b2d28dd5aaf2d45ada803c38b490a0a1eacf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-rest-polymorphic/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-rest-polymorphic/default.nix b/pkgs/development/python-modules/django-rest-polymorphic/default.nix
index 6691daca93fd..dd42827827f5 100644
--- a/pkgs/development/python-modules/django-rest-polymorphic/default.nix
+++ b/pkgs/development/python-modules/django-rest-polymorphic/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "django-rest-polymorphic";
-  version = "0.1.10";
+  version = "0.1.9";
   format = "setuptools";
 
   src = fetchFromGitHub {
