From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.luftdaten: 0.7.5 -> 0.8.0
Date: Sun, 25 Oct 2026 17:55:38 +0000
Message-ID: <578920.patch.eafb7be62ed2@nixpkgs.nixlore.dev>
In-Reply-To: <578920@nixpkgs.nixlore.dev>
References: <578920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578920/commits/eafb7be62ed2e2dc20773a7d4158336c31cdbc15
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-luftdaten/compare/0.7.5...0.8.0

Changelog: https://github.com/home-assistant-ecosystem/python-luftdaten/blob/0.8.0/CHANGES.rst
---
 pkgs/development/python-modules/luftdaten/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/luftdaten/default.nix b/pkgs/development/python-modules/luftdaten/default.nix
index 377e31db6176..17c11ece1a31 100644
--- a/pkgs/development/python-modules/luftdaten/default.nix
+++ b/pkgs/development/python-modules/luftdaten/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "luftdaten";
-  version = "0.7.5";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-luftdaten";
     tag = finalAttrs.version;
-    hash = "sha256-KZ89ufU7wWPFp1zthmao/cSFbUDWlJY4iBNQ19fgIBQ=";
+    hash = "sha256-jKau7KIl2Fvabl/3/YByNzN6Hz2m4ku4XdQNjVo2hnU=";
   };
 
   build-system = [ poetry-core ];
