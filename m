From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-vcache: 3.2.0 -> 3.3.0
Date: Sun, 06 Dec 2026 23:42:51 +0000
Message-ID: <598507.patch.93257134a079@nixpkgs.nixlore.dev>
In-Reply-To: <598507@nixpkgs.nixlore.dev>
References: <598507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598507/commits/93257134a07985a6d347102c8c42a49e8a55949f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-vcache/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-vcache/default.nix b/pkgs/development/python-modules/django-vcache/default.nix
index b23a592c357c..d37e35ab0bd5 100644
--- a/pkgs/development/python-modules/django-vcache/default.nix
+++ b/pkgs/development/python-modules/django-vcache/default.nix
@@ -14,19 +14,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-vcache";
-  version = "3.2.0";
+  version = "3.3.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vcache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KLA6Jel/+XTAECd22+TComo51RFZLvPqbOeVn/1VTO4=";
+    hash = "sha256-h6Mfl6ZZxzXPpnIXySKOeFmnd7cGT+EATOPbil1+KJ4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-YgOLIwqdjERf7krNx49gP5L8M07+oqtor2yT/AQ0y34=";
+    hash = "sha256-wH6aabUH+ksXFYLmXeWL3z0WT8GvyPcGPzVc3zYtF6Q=";
   };
 
   build-system = [ hatchling ];
