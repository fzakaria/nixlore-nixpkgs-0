From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onvif-parsers: 2.5.0 -> 3.0.0
Date: Sun, 08 Nov 2026 18:34:31 +0000
Message-ID: <585037.patch.098b83dc7067@nixpkgs.nixlore.dev>
In-Reply-To: <585037@nixpkgs.nixlore.dev>
References: <585037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585037/commits/098b83dc70674b4d0b9af79fb1e2cb1c517ad2d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/onvif-parsers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onvif-parsers/default.nix b/pkgs/development/python-modules/onvif-parsers/default.nix
index 44ce95db5449..832014541c07 100644
--- a/pkgs/development/python-modules/onvif-parsers/default.nix
+++ b/pkgs/development/python-modules/onvif-parsers/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onvif-parsers";
-  version = "2.5.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvideolibs";
     repo = "onvif-parsers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gFbyzQ7GUjFDjp2Pbnc3FzQLu35kXjmTD8H2g3nY4KE=";
+    hash = "sha256-tQ3w0jUueyw6rjxJb+qjeXGAlAGuDXOocuoA67DZRYQ=";
   };
 
   build-system = [ setuptools ];
