From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-structlog: 10.0.0 -> 10.1.0
Date: Tue, 02 Jun 2026 12:20:46 +0000
Message-ID: <527114.patch.7ae15534eb61@nixpkgs.nixlore.dev>
In-Reply-To: <527114@nixpkgs.nixlore.dev>
References: <527114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527114/commits/7ae15534eb615f5bc2a25a06a4c113e0b7cd17ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-structlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
index e65243d69722..39d4ea4398a5 100644
--- a/pkgs/development/python-modules/django-structlog/default.nix
+++ b/pkgs/development/python-modules/django-structlog/default.nix
@@ -24,14 +24,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-structlog";
-  version = "10.0.0";
+  version = "10.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrobichaud";
     repo = "django-structlog";
     tag = finalAttrs.version;
-    hash = "sha256-BNZ+nk2NK5x2YsTDZjH5BVizXAyLZhKp8zRvkWi068k=";
+    hash = "sha256-HQxvkArh0WPbVoIoiiSlb2YRk+cJvow/dE/O2JjMlIQ=";
   };
 
   build-system = [ setuptools ];
