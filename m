From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.guidata: 3.13.4 -> 3.14.2; fix tests
Date: Thu, 26 Feb 2026 16:23:27 +0000
Message-ID: <494421.patch.a29cc0f7aba6@nixpkgs.nixlore.dev>
In-Reply-To: <494421@nixpkgs.nixlore.dev>
References: <494421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494421/commits/a29cc0f7aba667a7a36432fef0ea2dcf81ea4986
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/PlotPyStack/guidata/issues/98

Diff: https://github.com/PlotPyStack/guidata/compare/v3.13.4...v3.14.2

Changelog: https://github.com/PlotPyStack/guidata/blob/v3.14.2/CHANGELOG.md
---
 pkgs/development/python-modules/guidata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
index edb94e014924..fdb585d700dc 100644
--- a/pkgs/development/python-modules/guidata/default.nix
+++ b/pkgs/development/python-modules/guidata/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "guidata";
-  version = "3.13.4";
+  version = "3.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PlotPyStack";
     repo = "guidata";
     tag = "v${version}";
-    hash = "sha256-JuYxPkKeOQOzoDiyk50IhAiICUcKptyD5RUx4DaiOOI=";
+    hash = "sha256-iUfZX51Ef1PY7roy9ER8hG34BAhCLs3Sagoasd5BT3E=";
   };
 
   build-system = [
