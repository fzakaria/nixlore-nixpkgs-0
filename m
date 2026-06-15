From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pip-audit: 2.10.0 -> 2.10.1
Date: Mon, 15 Jun 2026 06:37:17 +0000
Message-ID: <531901.patch.44bc9deaefa2@nixpkgs.nixlore.dev>
In-Reply-To: <531901@nixpkgs.nixlore.dev>
References: <531901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531901/commits/44bc9deaefa2021f4743280466b97fa6c683f217
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trailofbits/pip-audit/compare/v2.10.0...v2.10.1

Changelog: https://github.com/pypa/pip-audit/releases/tag/v2.10.1
---
 pkgs/by-name/pi/pip-audit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pip-audit/package.nix b/pkgs/by-name/pi/pip-audit/package.nix
index 1aa8f943f2a9..88fd6b3a9153 100644
--- a/pkgs/by-name/pi/pip-audit/package.nix
+++ b/pkgs/by-name/pi/pip-audit/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pip-audit";
-  version = "2.10.0";
+  version = "2.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "pip-audit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fnIwtXFswKcfz/8VssL4UVukwkq6CC63NCyqqbqziO8=";
+    hash = "sha256-+R8X7KIQz6Gm88IigZmMagz5l1eJ2bO8zAUNZqunotI=";
   };
 
   pythonRelaxDeps = [ "cyclonedx-python-lib" ];
