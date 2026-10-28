From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linearmodels: 7.0 -> 7.1
Date: Wed, 28 Oct 2026 00:32:45 +0000
Message-ID: <579864.patch.6101e3a78c17@nixpkgs.nixlore.dev>
In-Reply-To: <579864@nixpkgs.nixlore.dev>
References: <579864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579864/commits/6101e3a78c170b2ce2972b11a6f1465bfeae00bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linearmodels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linearmodels/default.nix b/pkgs/development/python-modules/linearmodels/default.nix
index 5e5bceb6daf8..5ce755718192 100644
--- a/pkgs/development/python-modules/linearmodels/default.nix
+++ b/pkgs/development/python-modules/linearmodels/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linearmodels";
-  version = "7.0";
+  version = "7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bashtage";
     repo = "linearmodels";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/unFszNGaEPsoXDtaS3tsLnsX4A6e7Y88O8pDrf4nKc=";
+    hash = "sha256-j+W1AHiIX8qTvtGoms8UPBkcniarlTLNACksnlIc7b8=";
   };
 
   # tries to execute linearmodels/_build/git_version.py at build time
