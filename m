From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-bootstrap3: 26.2 -> 26.3
Date: Tue, 13 Oct 2026 03:02:44 +0000
Message-ID: <573461.patch.a822d7a4a6b7@nixpkgs.nixlore.dev>
In-Reply-To: <573461@nixpkgs.nixlore.dev>
References: <573461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573461/commits/a822d7a4a6b75f9c92037ba666eaf61c5eb135d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-bootstrap3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap3/default.nix b/pkgs/development/python-modules/django-bootstrap3/default.nix
index a8c853dbe55b..5775cb63253f 100644
--- a/pkgs/development/python-modules/django-bootstrap3/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap3/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "django-bootstrap3";
-  version = "26.2";
+  version = "26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zostera";
     repo = "django-bootstrap3";
     tag = "v${version}";
-    hash = "sha256-vK7JDIR3Ts0xRj5qZwEDmjJRJuHMnb/SDhlm/FpCcvc=";
+    hash = "sha256-8w8Wf+Iroow58AZN0/07VhFLRViXQ6sfOwM9G9lSSUA=";
   };
 
   postPatch = ''
