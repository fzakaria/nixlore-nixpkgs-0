From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-parler: 2.3 -> 2.4
Date: Sat, 16 May 2026 15:31:39 +0000
Message-ID: <520979.patch.99d34dc9c03b@nixpkgs.nixlore.dev>
In-Reply-To: <520979@nixpkgs.nixlore.dev>
References: <520979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520979/commits/99d34dc9c03b378be8377265087219b4e3e552ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-parler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-parler/default.nix b/pkgs/development/python-modules/django-parler/default.nix
index 2b64c0131d2b..c5afb90f1d04 100644
--- a/pkgs/development/python-modules/django-parler/default.nix
+++ b/pkgs/development/python-modules/django-parler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "django-parler";
-  version = "2.3";
+  version = "2.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-parler";
     repo = "django-parler";
     tag = "v${version}";
-    hash = "sha256-tRGifFPCXF3aa3PQWKw3tl1H1TY+lgcChUP1VdwG1cE=";
+    hash = "sha256-vX8/0J3at97KVjWx4qxYq4wJma/QCUFHERCfXjkBieE=";
   };
 
   build-system = [ setuptools ];
