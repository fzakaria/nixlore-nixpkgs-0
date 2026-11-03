From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] black: 26.5.1 -> 26.10.1
Date: Tue, 03 Nov 2026 11:21:17 +0000
Message-ID: <582641.patch.f403b51c3576@nixpkgs.nixlore.dev>
In-Reply-To: <582641@nixpkgs.nixlore.dev>
References: <582641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582641/commits/f403b51c35762eba9bb7b64d2c3cbb4d4823676c
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index ee547c137c06..3aa08c458868 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "black";
-  version = "26.5.1";
+  version = "26.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psf";
     repo = "black";
     tag = finalAttrs.version;
-    hash = "sha256-xALg9ta0U2V6i/b7VYiPKu0oNnHfg9T+XuK3CvqJmjs=";
+    hash = "sha256-vumVP4nzNTSkOT2Y2hY41WOF/39a6kIBHDaVFoKXYpk=";
   };
 
   build-system = [
