From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.metakernel: 0.30.4 -> 0.32.0
Date: Fri, 13 Mar 2026 18:18:29 +0000
Message-ID: <499636.patch.85bff7f20f90@nixpkgs.nixlore.dev>
In-Reply-To: <499636@nixpkgs.nixlore.dev>
References: <499636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499636/commits/85bff7f20f90048e4af8621d52a20543bce80800
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/metakernel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/metakernel/default.nix b/pkgs/development/python-modules/metakernel/default.nix
index 77065feb0f5e..feb40b6ef8f9 100644
--- a/pkgs/development/python-modules/metakernel/default.nix
+++ b/pkgs/development/python-modules/metakernel/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "metakernel";
-  version = "0.30.4";
+  version = "0.32.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-SIWPiGMNsEcPIkcT0HY4/9QRt1wxPwYxZGLUOjywgug=";
+    hash = "sha256-AxmEtMBinBKchhYtJ72N8mTWmTv5Ya7HMP23H6zv3bw=";
   };
 
   build-system = [ hatchling ];
