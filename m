From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heatzypy: 2.6.1 -> 2.6.2
Date: Tue, 17 Nov 2026 00:01:23 +0000
Message-ID: <589245.patch.d4dbb3b96579@nixpkgs.nixlore.dev>
In-Reply-To: <589245@nixpkgs.nixlore.dev>
References: <589245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589245/commits/d4dbb3b96579f83a33bfc323eaee0b6ec048adcd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cyr-ius/heatzypy/compare/2.6.1...2.6.2

Changelog: https://github.com/cyr-ius/heatzypy/releases/tag/2.6.2
---
 pkgs/development/python-modules/heatzypy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatzypy/default.nix b/pkgs/development/python-modules/heatzypy/default.nix
index 01c469a98bd6..574f76a629bb 100644
--- a/pkgs/development/python-modules/heatzypy/default.nix
+++ b/pkgs/development/python-modules/heatzypy/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "heatzypy";
-  version = "2.6.1";
+  version = "2.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Cyr-ius";
     repo = "heatzypy";
     tag = finalAttrs.version;
-    hash = "sha256-7hoei8uFDmSeqKSBmhmVoF5lZNuDkNqSFT+YjKPnJlk=";
+    hash = "sha256-sYBSLrPTkxvJRZY3wsp6QWHA2HDeiufyIvBVN7XjNPs=";
   };
 
   build-system = [
