From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stac-valid: 4.6.1 -> 4.6.4
Date: Thu, 26 Nov 2026 09:11:43 +0000
Message-ID: <593507.patch.38078bc65da6@nixpkgs.nixlore.dev>
In-Reply-To: <593507@nixpkgs.nixlore.dev>
References: <593507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593507/commits/38078bc65da6fd78d937912723fe33c226b9d65e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stac-valid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stac-valid/default.nix b/pkgs/development/python-modules/stac-valid/default.nix
index 1f46a75cc9c8..1c0236a34cb1 100644
--- a/pkgs/development/python-modules/stac-valid/default.nix
+++ b/pkgs/development/python-modules/stac-valid/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "stac-valid";
-  version = "4.6.1";
+  version = "4.6.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StacLabs";
     repo = "stac-validator";
     tag = "v${version}";
-    hash = "sha256-H4vhinsfOY4kM2YRGJrl8+9Wj91gKo5aj8sTZV/LHX0=";
+    hash = "sha256-ZnQV1eTgfWJLSRLXMDT+FnwXDFE2L76W/es3ihutEkA=";
   };
 
   build-system = [ setuptools ];
