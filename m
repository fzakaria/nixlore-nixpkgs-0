From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pwlf: 2.6.0 -> 2.7.0
Date: Mon, 12 Oct 2026 08:35:41 +0000
Message-ID: <573107.patch.5f1e2a6056a2@nixpkgs.nixlore.dev>
In-Reply-To: <573107@nixpkgs.nixlore.dev>
References: <573107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573107/commits/5f1e2a6056a2b9d5285a5d42b4dfd32e134101ab
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/v2.6.0...v2.7.0

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/v2.7.0/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 4e7d727dbadc..bdfa0d7309f9 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pwlf";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RBGOQTvnLm0XdIfDItce38Cdt8+tYr7SL0QzTbkS/fQ=";
+    hash = "sha256-Tyoe18wpHwzZ1AXt8MUa2cckaRRgYClYKkAPgaCwVIE=";
   };
 
   build-system = [
