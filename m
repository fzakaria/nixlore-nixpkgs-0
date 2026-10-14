From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-bootstrap4: 26.2 -> 26.3
Date: Wed, 14 Oct 2026 00:19:49 +0000
Message-ID: <573830.patch.dbfaf7f0af36@nixpkgs.nixlore.dev>
In-Reply-To: <573830@nixpkgs.nixlore.dev>
References: <573830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573830/commits/dbfaf7f0af36f11f7a4511cd23bad102254b3322
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-bootstrap4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap4/default.nix b/pkgs/development/python-modules/django-bootstrap4/default.nix
index a000b51e2632..3bcda9bea819 100644
--- a/pkgs/development/python-modules/django-bootstrap4/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap4/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "django-bootstrap4";
-  version = "26.2";
+  version = "26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zostera";
     repo = "django-bootstrap4";
     tag = "v${version}";
-    hash = "sha256-7MmooIDiZFlrOm/vwIU57wEzdIyw6dEDkgFCYydOFxo=";
+    hash = "sha256-+Kp0vuJ+36kF3FvBHyyNpgQpsCEQPnyvBjITeP+Dc6M=";
   };
 
   postPatch = ''
