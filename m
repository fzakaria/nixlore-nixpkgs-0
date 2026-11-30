From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdf2image: 1.17.0 -> 1.17.1
Date: Mon, 30 Nov 2026 02:30:19 +0000
Message-ID: <595332.patch.793a4f9aaf43@nixpkgs.nixlore.dev>
In-Reply-To: <595332@nixpkgs.nixlore.dev>
References: <595332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595332/commits/793a4f9aaf43da26d889a5e5d0caf06aaf980ef2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdf2image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdf2image/default.nix b/pkgs/development/python-modules/pdf2image/default.nix
index 5347ffbb5d08..0b9e7e47bd05 100644
--- a/pkgs/development/python-modules/pdf2image/default.nix
+++ b/pkgs/development/python-modules/pdf2image/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pdf2image";
-  version = "1.17.0";
+  version = "1.17.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6qlZvBFrQg3X7EFfyuSbmBAN2j3RjNL9+obQnxEvbVc=";
+    hash = "sha256-i3hAGlU295TaZmofQAK+/C1YmL1MFLgZoFzKFoZUJcg=";
   };
 
   postPatch = ''
