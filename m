From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-tree-queries: 0.25.1 -> 0.26.1
Date: Wed, 09 Sep 2026 12:32:58 +0000
Message-ID: <561590.patch.80ef8679702b@nixpkgs.nixlore.dev>
In-Reply-To: <561590@nixpkgs.nixlore.dev>
References: <561590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561590/commits/80ef8679702b32dc4dadda5ccd537c9da7e4b5a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-tree-queries/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-tree-queries/default.nix b/pkgs/development/python-modules/django-tree-queries/default.nix
index 32e4ae72f176..0e95ab640fc7 100644
--- a/pkgs/development/python-modules/django-tree-queries/default.nix
+++ b/pkgs/development/python-modules/django-tree-queries/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "django-tree-queries";
-  version = "0.25.1";
+  version = "0.26.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "feincms";
     repo = "django-tree-queries";
     tag = version;
-    hash = "sha256-Ev6vEjQuPuUhWINRJelaAAvMUAsIB+5ilhSCaTikKW0=";
+    hash = "sha256-V6QcRF4Li/nvSFh4z83IKpqitcJ7n+V8V06TVJ73Qn0=";
   };
 
   build-system = [
