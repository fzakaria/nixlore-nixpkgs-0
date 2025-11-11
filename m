From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-iso639: 2025.2.18 -> 2025.11.11
Date: Tue, 11 Nov 2025 21:25:05 +0000
Message-ID: <460774.patch.2fa5ee84a5e1@nixpkgs.nixlore.dev>
In-Reply-To: <460774@nixpkgs.nixlore.dev>
References: <460774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460774/commits/2fa5ee84a5e1d02e403df781659902ce68e8c12e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jacksonllee/iso639/compare/v2025.2.18...v2025.11.11

Changelog: https://github.com/jacksonllee/iso639/blob/v2025.11.11/CHANGELOG.md
---
 pkgs/development/python-modules/python-iso639/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
index f467a5393258..44f006385fec 100644
--- a/pkgs/development/python-modules/python-iso639/default.nix
+++ b/pkgs/development/python-modules/python-iso639/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-iso639";
-  version = "2025.2.18";
+  version = "2025.11.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jacksonllee";
     repo = "iso639";
     tag = "v${version}";
-    hash = "sha256-CVLyeXA0FXLCthNO3SLgTvxi4sJI5fPhuqEbnDb4L/s=";
+    hash = "sha256-XFgtb19tL1/FwCMx9wHesBunyRVhY3cEVh2nq2jtqk4=";
   };
 
   build-system = [ setuptools ];
