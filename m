From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.serializable: 1.7.0 -> 1.8.3
Date: Thu, 26 Nov 2026 17:54:19 +0000
Message-ID: <593742.patch.aa4a413e0d1f@nixpkgs.nixlore.dev>
In-Reply-To: <593742@nixpkgs.nixlore.dev>
References: <593742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593742/commits/aa4a413e0d1f79e02a4fb0ba11398214ac428db4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 93a1197e05c3..00536bb57fd2 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "serializable";
-  version = "1.7.0";
+  version = "1.8.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "serializable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AvwoXxCWs2RF6F15mjrce84Vmg1N53V6Jk/HoOW/R70=";
+    hash = "sha256-KZBx1Jmq+Y0nRf6miNOIQRTkbTdXMduchTx8bckt3Dc=";
   };
 
   build-system = [ setuptools ];
