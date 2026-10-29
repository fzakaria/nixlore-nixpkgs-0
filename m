From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.onedrive-personal-sdk: 0.1.7 -> 0.2.0
Date: Thu, 29 Oct 2026 03:53:34 +0000
Message-ID: <580371.patch.1383e2ed2a24@nixpkgs.nixlore.dev>
In-Reply-To: <580371@nixpkgs.nixlore.dev>
References: <580371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580371/commits/1383e2ed2a24278c9ff4846bb97eb497a4f47461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/onedrive-personal-sdk/compare/v0.1.7...v0.2.0

Changelog: https://github.com/zweckj/onedrive-personal-sdk/releases/tag/v0.2.0
---
 .../python-modules/onedrive-personal-sdk/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onedrive-personal-sdk/default.nix b/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
index a8c0e4075e5b..642a250d4516 100644
--- a/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
+++ b/pkgs/development/python-modules/onedrive-personal-sdk/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "onedrive-personal-sdk";
-  version = "0.1.7";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "onedrive-personal-sdk";
     tag = "v${version}";
-    hash = "sha256-V95lfq8GnuitdFbY8MPpX0kyvj8Gx24W2NFeKp0FsSo=";
+    hash = "sha256-fWD0GxGSNQZyVZoQRDP3KD3VS716BnptYmDxkmNw0Bs=";
   };
 
   build-system = [ setuptools ];
