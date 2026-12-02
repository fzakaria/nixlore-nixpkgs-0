From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydeako-community: 0.7.1 -> 0.7.2
Date: Wed, 02 Dec 2026 00:43:12 +0000
Message-ID: <596359.patch.a150a4d688ed@nixpkgs.nixlore.dev>
In-Reply-To: <596359@nixpkgs.nixlore.dev>
References: <596359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596359/commits/a150a4d688ed0c4a838fb87565a15b3d5f7532fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeako-community/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydeako-community/default.nix b/pkgs/development/python-modules/pydeako-community/default.nix
index f76286345e06..9d3808500b4d 100644
--- a/pkgs/development/python-modules/pydeako-community/default.nix
+++ b/pkgs/development/python-modules/pydeako-community/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydeako-community";
-  version = "0.7.1";
+  version = "0.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydeako-community";
     repo = "pydeako";
     tag = finalAttrs.version;
-    hash = "sha256-BXB66Pt5rL0Xa9tZRsIqDTkQxmaN04iytF0jlwgzHIM=";
+    hash = "sha256-FAAFCym2wBVMdoD+ivSejuZelseD5+xcmF2jlIjRhng=";
   };
 
   postPatch = ''
