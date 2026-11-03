From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.confight: 2.0 -> 2.0.0-2
Date: Tue, 03 Nov 2026 17:23:32 +0000
Message-ID: <582755.patch.50a5e14a2fdf@nixpkgs.nixlore.dev>
In-Reply-To: <582755@nixpkgs.nixlore.dev>
References: <582755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582755/commits/50a5e14a2fdfb8070fc5eaf349df97ad0c684f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/confight/default.nix b/pkgs/development/python-modules/confight/default.nix
index 875424f73b2f..4d728700b111 100644
--- a/pkgs/development/python-modules/confight/default.nix
+++ b/pkgs/development/python-modules/confight/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "confight";
-  version = "2.0";
+  version = "2.0.0-2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Avature";
     repo = "confight";
     tag = finalAttrs.version;
-    hash = "sha256-3tsTVCtnFk9qNv3oGg96OKoRIke0Q//pW3iZAdh1g4s=";
+    hash = "sha256-FudWRHk3rZGRSAE/yZr792CgD5i47ZwLlpgKUdy+5lQ=";
   };
 
   build-system = [ setuptools ];
