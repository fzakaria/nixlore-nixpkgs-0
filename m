From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioaquarite: 0.12.2 -> 0.13.1
Date: Tue, 06 Oct 2026 02:26:17 +0000
Message-ID: <570717.patch.e72ba1257863@nixpkgs.nixlore.dev>
In-Reply-To: <570717@nixpkgs.nixlore.dev>
References: <570717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570717/commits/e72ba125786398f827bb9ef6b5d84104bc1273b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioaquarite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioaquarite/default.nix b/pkgs/development/python-modules/aioaquarite/default.nix
index 303706732c11..c64a43b69dab 100644
--- a/pkgs/development/python-modules/aioaquarite/default.nix
+++ b/pkgs/development/python-modules/aioaquarite/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioaquarite";
-  version = "0.12.2";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdebrus";
     repo = "aioaquarite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PtBK7LhNkoWv8qpSR/tiMCh78OIP5/Me/R4w6X1Fijg=";
+    hash = "sha256-CxbBErzTN3+CnCgHRgoc9SufhyUg+bUPJA9o4e+e2+A=";
   };
 
   build-system = [ setuptools ];
