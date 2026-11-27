From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stac-valid: 4.6.1 -> 4.6.4
Date: Fri, 27 Nov 2026 00:47:43 +0000
Message-ID: <593927.patch.ec708fb362a2@nixpkgs.nixlore.dev>
In-Reply-To: <593927@nixpkgs.nixlore.dev>
References: <593927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593927/commits/ec708fb362a228000becf3bc463abc92c8b51466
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
