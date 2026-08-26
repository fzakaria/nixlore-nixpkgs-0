From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi-mail: 1.6.5 -> 1.6.8
Date: Wed, 26 Aug 2026 12:22:50 +0000
Message-ID: <556721.patch.f6b5d13b2328@nixpkgs.nixlore.dev>
In-Reply-To: <556721@nixpkgs.nixlore.dev>
References: <556721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556721/commits/f6b5d13b2328b883c3f79e35abdd716e47668dea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sabuhish/fastapi-mail/compare/v1.6.5...v1.6.8

Changelog: https://github.com/sabuhish/fastapi-mail/releases/tag/v1.6.8
---
 pkgs/development/python-modules/fastapi-mail/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi-mail/default.nix b/pkgs/development/python-modules/fastapi-mail/default.nix
index ba131039b2ad..837a2be8723c 100644
--- a/pkgs/development/python-modules/fastapi-mail/default.nix
+++ b/pkgs/development/python-modules/fastapi-mail/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi-mail";
-  version = "1.6.5";
+  version = "1.6.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sabuhish";
     repo = "fastapi-mail";
-    tag = finalAttrs.version;
-    hash = "sha256-7Of7PSfY5lFbuxqBM5IyCnOa1CwbOijruSSrRylz3S8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KWwR/p3CFjQCLPa+TRFVLwVn+y5pqs7ZjRnce2f5B0U=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
