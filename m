From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-probes: 1.7.0 -> 1.8.0
Date: Sat, 22 Nov 2025 05:41:38 +0000
Message-ID: <463931.patch.1f0bcf403b05@nixpkgs.nixlore.dev>
In-Reply-To: <463931@nixpkgs.nixlore.dev>
References: <463931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463931/commits/1f0bcf403b0583c4dd29b52d11b413338d7bbf34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-probes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-probes/default.nix b/pkgs/development/python-modules/django-probes/default.nix
index e8952bb887d6..a3bcec1ab7ed 100644
--- a/pkgs/development/python-modules/django-probes/default.nix
+++ b/pkgs/development/python-modules/django-probes/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "django-probes";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "painless-software";
     repo = "django-probes";
     rev = version;
-    hash = "sha256-n3GI7fNxZkR0ZrI843q0EjkSfSK4LpUox09FFpigJY8=";
+    hash = "sha256-opto5AAUPhEsWbYh7nItUw7qNoUfOFFZ7tw5agWGBSg=";
   };
 
   build-system = [
