From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marklas: 0.8.6 -> 0.8.7
Date: Sun, 06 Dec 2026 17:50:35 +0000
Message-ID: <598394.patch.91aff227f75a@nixpkgs.nixlore.dev>
In-Reply-To: <598394@nixpkgs.nixlore.dev>
References: <598394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598394/commits/91aff227f75acae3073a014fb1ab1d2c870f78b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/marklas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marklas/default.nix b/pkgs/development/python-modules/marklas/default.nix
index 95722dc6a613..ab7188adcdaa 100644
--- a/pkgs/development/python-modules/marklas/default.nix
+++ b/pkgs/development/python-modules/marklas/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "marklas";
-  version = "0.8.6";
+  version = "0.8.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "byExist";
     repo = "marklas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vzjU1a/uWho9SpPO7RC3fgs3iXnh8BD3uCLTnZge2Po=";
+    hash = "sha256-wcN1l4L1vsVCaswKUePYx4P3nG1hgn/C6dy7cLhxNIE=";
   };
 
   postPatch = ''
