From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyorc: 0.10.0 -> 0.11.0
Date: Sun, 12 Apr 2026 16:45:10 +0000
Message-ID: <509307.patch.d47248f2c985@nixpkgs.nixlore.dev>
In-Reply-To: <509307@nixpkgs.nixlore.dev>
References: <509307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509307/commits/d47248f2c9856663075cb38443fb5688c8b70150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyorc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
index bd55a275fca2..f2734d07e2a9 100644
--- a/pkgs/development/python-modules/pyorc/default.nix
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyorc";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "noirello";
     repo = "pyorc";
     tag = "v${version}";
-    hash = "sha256-2w3Qh6g+Yg+D10kTow9YR6B6FhQ+z2DvgDy5GtYxH4g=";
+    hash = "sha256-HI6TLpxAFDDYcAGWEOHCMNlAhXxCOFVMVKmWch8BevE=";
   };
 
   postPatch = ''
