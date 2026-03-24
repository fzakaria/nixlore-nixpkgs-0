From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ghmap: 2.0.3 -> 2.0.4
Date: Tue, 24 Mar 2026 01:10:27 +0000
Message-ID: <502888.patch.8642ee21e523@nixpkgs.nixlore.dev>
In-Reply-To: <502888@nixpkgs.nixlore.dev>
References: <502888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502888/commits/8642ee21e523f74ecfe2d64ec302132c5be8fdf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ghmap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ghmap/default.nix b/pkgs/development/python-modules/ghmap/default.nix
index 10e26fb89714..b45e339fcefa 100644
--- a/pkgs/development/python-modules/ghmap/default.nix
+++ b/pkgs/development/python-modules/ghmap/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ghmap";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sgl-umons";
     repo = "ghmap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UF7Zxrm+thZeAKPiCaI5t4NbDzuUU3oosPsb0Cgv9t0=";
+    hash = "sha256-FXeLSCoZRkHVXDtV/L75mACdU3MvOOSe3Cw6U2+6FfE=";
   };
 
   build-system = [
