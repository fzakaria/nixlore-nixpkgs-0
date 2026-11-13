From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-roborock: 7.15.2 -> 7.22.0
Date: Fri, 13 Nov 2026 21:20:11 +0000
Message-ID: <587843.patch.77e4d599d397@nixpkgs.nixlore.dev>
In-Reply-To: <587843@nixpkgs.nixlore.dev>
References: <587843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587843/commits/77e4d599d39770ac06f33ca542ebf0f9a8a281c8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-roborock/python-roborock/compare/v7.15.2...v7.22.0

Changelog: https://github.com/Python-roborock/python-roborock/blob/v7.22.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-roborock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-roborock/default.nix b/pkgs/development/python-modules/python-roborock/default.nix
index a93470be1027..2736403e49c0 100644
--- a/pkgs/development/python-modules/python-roborock/default.nix
+++ b/pkgs/development/python-modules/python-roborock/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-roborock";
-  version = "7.15.2";
+  version = "7.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-roborock";
     repo = "python-roborock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9sfmdBws/F1D0tDGVr7YyzK7vr9AYYPJ5nfcrtyduiE=";
+    hash = "sha256-bR0EsNvPzG6oixExRwn1gST9hnr2W3xLd4AYaFrEBbc=";
   };
 
   pythonRelaxDeps = [
