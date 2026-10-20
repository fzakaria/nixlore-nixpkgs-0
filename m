From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-mptt: 0.18 -> 0.21
Date: Tue, 20 Oct 2026 00:11:56 +0000
Message-ID: <576171.patch.93c0c9cbb93b@nixpkgs.nixlore.dev>
In-Reply-To: <576171@nixpkgs.nixlore.dev>
References: <576171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576171/commits/93c0c9cbb93bb84356d97cea68ccc8e2bc55fd04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-mptt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-mptt/default.nix b/pkgs/development/python-modules/django-mptt/default.nix
index e2f03a59e8f4..1ee175cc9fab 100644
--- a/pkgs/development/python-modules/django-mptt/default.nix
+++ b/pkgs/development/python-modules/django-mptt/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "django-mptt";
-  version = "0.18";
+  version = "0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-mptt";
     repo = "django-mptt";
     rev = version;
-    hash = "sha256-UJQwjOde0DkG/Pa/pd2htnp4KEn5KwYAo8GP5A7/h+I=";
+    hash = "sha256-GdY6ISaaG8sTVEOrLGUO0dOKHgsPVDuwdUGAn0UBNNM=";
   };
 
   build-system = [ hatchling ];
