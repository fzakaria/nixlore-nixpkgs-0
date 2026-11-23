From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-compressor: 4.6 -> 4.7
Date: Mon, 23 Nov 2026 22:13:51 +0000
Message-ID: <592301.patch.899b46fe65bf@nixpkgs.nixlore.dev>
In-Reply-To: <592301@nixpkgs.nixlore.dev>
References: <592301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592301/commits/899b46fe65bf8a55b5f28f05bad43921bc5d8f14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-compressor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-compressor/default.nix b/pkgs/development/python-modules/django-compressor/default.nix
index 6e1686fe0b8b..47da97481f7a 100644
--- a/pkgs/development/python-modules/django-compressor/default.nix
+++ b/pkgs/development/python-modules/django-compressor/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "django-compressor";
-  version = "4.6";
+  version = "4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-compressor";
     repo = "django-compressor";
     tag = version;
-    hash = "sha256-ymht/nl3UUFXLc54aqDADXArVG6jUNQppBJCNKp2P68=";
+    hash = "sha256-x8M4GfxUzRE/qkfngf8Mtj4ZTsuS4KAsA5iEeW7j6RM=";
   };
 
   build-system = [
