From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-scopes: 2.1.0 -> 2.2.0
Date: Tue, 17 Nov 2026 00:25:40 +0000
Message-ID: <589255.patch.e0347143057e@nixpkgs.nixlore.dev>
In-Reply-To: <589255@nixpkgs.nixlore.dev>
References: <589255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589255/commits/e0347143057e7042d9dd0b6d23d81ee456bea38b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-scopes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-scopes/default.nix b/pkgs/development/python-modules/django-scopes/default.nix
index 0e52b3f40f01..1d2ff60d5c0f 100644
--- a/pkgs/development/python-modules/django-scopes/default.nix
+++ b/pkgs/development/python-modules/django-scopes/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-scopes";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-scopes";
     tag = finalAttrs.version;
-    hash = "sha256-VtZfwWS6qcY1kthJ6qXf/nwxZpJxu5x41xjjR58wCM0=";
+    hash = "sha256-D04SqB+k7XnbkUY4ekrY7sz63DOcJlcaLR9kWhfxMco=";
   };
 
   build-system = [ setuptools ];
