From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-markdownx: 4.0.9 -> 4.0.11
Date: Mon, 25 May 2026 17:56:54 +0000
Message-ID: <524115.patch.3b96304d28f9@nixpkgs.nixlore.dev>
In-Reply-To: <524115@nixpkgs.nixlore.dev>
References: <524115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524115/commits/3b96304d28f9bfea8d7772f2d0a2fd5a181d775a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-markdownx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-markdownx/default.nix b/pkgs/development/python-modules/django-markdownx/default.nix
index 687a4e578b30..97f37c7a85c2 100644
--- a/pkgs/development/python-modules/django-markdownx/default.nix
+++ b/pkgs/development/python-modules/django-markdownx/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "django-markdownx";
-  version = "4.0.9";
+  version = "4.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "neutronX";
     repo = "django-markdownx";
     tag = "v${version}";
-    hash = "sha256-il9bXi8URq7mQMCyKl5ikHT4nH2R9ixMDHSpH8gfnVU=";
+    hash = "sha256-dTNWTXHj5Tk77/XdIgfFGLir0JhlhwcWAIKDax8qM9M=";
   };
 
   nativeBuildInputs = [ setuptools ];
