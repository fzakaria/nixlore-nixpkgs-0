From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adscan: 13.2.0 -> 14.0.0
Date: Sat, 14 Nov 2026 16:51:20 +0000
Message-ID: <588268.patch.7369845920c7@nixpkgs.nixlore.dev>
In-Reply-To: <588268@nixpkgs.nixlore.dev>
References: <588268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588268/commits/7369845920c745ec23125fa3c441f6835f1f8850
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ADScanPro/adscan/compare/v13.2.0...v14.0.0

Changelog: https://github.com/ADScanPro/adscan/blob/refs/tags/v14.0.0/CHANGELOG.md
---
 pkgs/by-name/ad/adscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adscan/package.nix b/pkgs/by-name/ad/adscan/package.nix
index f01a7ed9d1ac..5855aaa54a5e 100644
--- a/pkgs/by-name/ad/adscan/package.nix
+++ b/pkgs/by-name/ad/adscan/package.nix
@@ -15,14 +15,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "adscan";
-  version = "13.2.0";
+  version = "14.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ADScanPro";
     repo = "adscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5sMoN+aH+u9Fp+AWorhrm4TlKaIWTwjVhuvO33SnMGg=";
+    hash = "sha256-z0L8AF5dYMoxPKYazXrofeBcBsI+YjkprIqnefJ9fkE=";
   };
 
   pythonRelaxDeps = [ "credsweeper" ];
