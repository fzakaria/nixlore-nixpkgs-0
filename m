From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stac-valid: 4.6.4 -> 4.9.1
Date: Sun, 06 Dec 2026 09:33:37 +0000
Message-ID: <598261.patch.24a4208e355f@nixpkgs.nixlore.dev>
In-Reply-To: <598261@nixpkgs.nixlore.dev>
References: <598261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598261/commits/24a4208e355f7c9eb84320dc12ed1336f81211df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stac-valid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stac-valid/default.nix b/pkgs/development/python-modules/stac-valid/default.nix
index 1c0236a34cb1..16123db91ce2 100644
--- a/pkgs/development/python-modules/stac-valid/default.nix
+++ b/pkgs/development/python-modules/stac-valid/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "stac-valid";
-  version = "4.6.4";
+  version = "4.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "StacLabs";
     repo = "stac-validator";
     tag = "v${version}";
-    hash = "sha256-ZnQV1eTgfWJLSRLXMDT+FnwXDFE2L76W/es3ihutEkA=";
+    hash = "sha256-NcX3G8nwMgZwxjdp74L1+9ZHGWsJBRk792R1VCTbdCY=";
   };
 
   build-system = [ setuptools ];
