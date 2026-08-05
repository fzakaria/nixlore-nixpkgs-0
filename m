From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] streamlit: 1.60.0 -> 1.61.0
Date: Wed, 05 Aug 2026 02:38:09 +0000
Message-ID: <549375.patch.1f04b24e0bc0@nixpkgs.nixlore.dev>
In-Reply-To: <549375@nixpkgs.nixlore.dev>
References: <549375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549375/commits/1f04b24e0bc0638f1c0b4c49dbcbce20c312b46c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
index b7e30c223155..54fe3873fc4d 100644
--- a/pkgs/development/python-modules/streamlit/default.nix
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -34,12 +34,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "streamlit";
-  version = "1.60.0";
+  version = "1.61.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-CfL90qq707NWCVN5VoHdZ11UeayCwh/C3Ora+b1ITqM=";
+    hash = "sha256-EylIL/Im227YUVRYTDKtc6X4AZrePgVVNgRcTr5+Gzc=";
   };
 
   build-system = [ setuptools ];
