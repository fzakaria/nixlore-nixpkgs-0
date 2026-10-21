From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiovban: 1.1.0 -> 1.1.1
Date: Wed, 21 Oct 2026 04:52:53 +0000
Message-ID: <576687.patch.637e519bb262@nixpkgs.nixlore.dev>
In-Reply-To: <576687@nixpkgs.nixlore.dev>
References: <576687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576687/commits/637e519bb2626a66178841ad767e30450847ddca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiovban/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiovban/default.nix b/pkgs/development/python-modules/aiovban/default.nix
index 5f56f697b3e9..5dc99b404fc0 100644
--- a/pkgs/development/python-modules/aiovban/default.nix
+++ b/pkgs/development/python-modules/aiovban/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiovban";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wmbest2";
     repo = "aiovban";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yPp4+aQGJISTIFI/OoO7+mAR8daEytxrQn21SsFWEyc=";
+    hash = "sha256-lVjXrAutr7tMgLUMJeHUJMX9iz0KxQHky+P3hwZCjTQ=";
   };
 
   postPatch = ''
