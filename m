From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heatzypy: 2.5.9 -> 2.6.1
Date: Sun, 13 Sep 2026 06:52:54 +0000
Message-ID: <562800.patch.4b669c6a6405@nixpkgs.nixlore.dev>
In-Reply-To: <562800@nixpkgs.nixlore.dev>
References: <562800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562800/commits/4b669c6a640588f0955922973530594e770a044d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cyr-ius/heatzypy/compare/2.5.9...2.6.1

Changelog: https://github.com/cyr-ius/heatzypy/releases/tag/2.6.1
---
 pkgs/development/python-modules/heatzypy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatzypy/default.nix b/pkgs/development/python-modules/heatzypy/default.nix
index d7f9236ff0c7..01c469a98bd6 100644
--- a/pkgs/development/python-modules/heatzypy/default.nix
+++ b/pkgs/development/python-modules/heatzypy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "heatzypy";
-  version = "2.5.9";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cyr-ius";
     repo = "heatzypy";
     tag = finalAttrs.version;
-    hash = "sha256-6vdzxQGNQSMCFYA/nQ2T72RUWmBRvb9v0YcxVbjtG94=";
+    hash = "sha256-7hoei8uFDmSeqKSBmhmVoF5lZNuDkNqSFT+YjKPnJlk=";
   };
 
   build-system = [
