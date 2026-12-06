From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.serializable: 1.8.3 -> 1.8.4
Date: Sun, 06 Dec 2026 19:57:50 +0000
Message-ID: <598429.patch.ce8a0d1dde21@nixpkgs.nixlore.dev>
In-Reply-To: <598429@nixpkgs.nixlore.dev>
References: <598429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598429/commits/ce8a0d1dde21fd417d1993561e59c4a850e2feff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serializable/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index 00536bb57fd2..86d65f6e5f1e 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "serializable";
-  version = "1.8.3";
+  version = "1.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "serializable";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KZBx1Jmq+Y0nRf6miNOIQRTkbTdXMduchTx8bckt3Dc=";
+    hash = "sha256-OxnglzeHDXUJjp3UGH6h6YKwasrjKAFGt2HOgiadHTs=";
   };
 
   build-system = [ setuptools ];
