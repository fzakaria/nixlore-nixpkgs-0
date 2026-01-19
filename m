From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-filer: 3.4.1 -> 3.4.3
Date: Mon, 19 Jan 2026 09:47:15 +0000
Message-ID: <481589.patch.502a92dc61b3@nixpkgs.nixlore.dev>
In-Reply-To: <481589@nixpkgs.nixlore.dev>
References: <481589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481589/commits/502a92dc61b3be4462411d7637943504754ccc52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-filer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
index 35723823656f..5aaab801e51b 100644
--- a/pkgs/development/python-modules/django-filer/default.nix
+++ b/pkgs/development/python-modules/django-filer/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "django-filer";
-  version = "3.4.1";
+  version = "3.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-cms";
     repo = "django-filer";
     tag = version;
-    hash = "sha256-lbt7Tk+BJX9sesIPjZ0bIpE0RzO4nH/TAdimowfYtkA=";
+    hash = "sha256-Zy1CkQL3FEJ4YDv0VGuRKS8XlqvFT6HjnGGZFSgOPew=";
   };
 
   build-system = [ setuptools ];
