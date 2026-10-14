From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-django_4_12: 4.12.0 -> 4.14.0
Date: Wed, 14 Oct 2026 16:45:24 +0000
Message-ID: <574059.patch.db6fef096d63@nixpkgs.nixlore.dev>
In-Reply-To: <574059@nixpkgs.nixlore.dev>
References: <574059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574059/commits/db6fef096d63fcf5cb651f1bd9ba7d4c82626374
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pytest-django_4_12/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-django_4_12/default.nix b/pkgs/development/python-modules/pytest-django_4_12/default.nix
index fc5cb01cf15d..e6efe6052994 100644
--- a/pkgs/development/python-modules/pytest-django_4_12/default.nix
+++ b/pkgs/development/python-modules/pytest-django_4_12/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-django";
-  version = "4.12.0";
+  version = "4.14.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytest_django";
     inherit (finalAttrs) version;
-    hash = "sha256-35TsgZqDyJecj23hPZzfvnbowh05Rzz+K0DJ/Jvjx1g=";
+    hash = "sha256-Jnh90/Qiz7q49VuAp3bi7ep6EQkst06WC+8TElFXCO8=";
   };
 
   build-system = [
