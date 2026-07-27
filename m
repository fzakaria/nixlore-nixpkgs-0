From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.subliminal: 2.6.0 -> 2.7.1
Date: Mon, 27 Jul 2026 13:54:32 +0000
Message-ID: <546308.patch.a0925d5efc83@nixpkgs.nixlore.dev>
In-Reply-To: <546308@nixpkgs.nixlore.dev>
References: <546308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546308/commits/a0925d5efc832ed49dbd5a11a88f6a2104c274be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subliminal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
index b4259ad2a3d5..dc6a28830d64 100644
--- a/pkgs/development/python-modules/subliminal/default.nix
+++ b/pkgs/development/python-modules/subliminal/default.nix
@@ -40,14 +40,14 @@
 
 buildPythonPackage rec {
   pname = "subliminal";
-  version = "2.6.0";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Diaoul";
     repo = "subliminal";
     tag = version;
-    hash = "sha256-fNrWdj8jnTH8O7mrltyApgBOd7zMA5wcaMizG6/Z0BU=";
+    hash = "sha256-jz1+wSBt67ExeGszJKsZ0QPaE7Z4Y/qZKZA+cWWy0Ag=";
   };
 
   build-system = [
