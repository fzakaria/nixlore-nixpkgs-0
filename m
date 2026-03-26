From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-multiaddr: 0.0.11 -> 0.2.0
Date: Thu, 26 Mar 2026 02:27:11 +0000
Message-ID: <503570.patch.12bd0cc78212@nixpkgs.nixlore.dev>
In-Reply-To: <503570@nixpkgs.nixlore.dev>
References: <503570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503570/commits/12bd0cc782127ed6027370b79d6b53ef89de045c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-multiaddr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-multiaddr/default.nix b/pkgs/development/python-modules/py-multiaddr/default.nix
index 9b002fd4058e..01d092614895 100644
--- a/pkgs/development/python-modules/py-multiaddr/default.nix
+++ b/pkgs/development/python-modules/py-multiaddr/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "py-multiaddr";
-  version = "0.0.11";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "multiformats";
     repo = "py-multiaddr";
     tag = "v${version}";
-    hash = "sha256-mlHcuLVtczp3APXJFkWbjeY7xU39eFERa8hhiOEwBSU=";
+    hash = "sha256-F9qklMQ3YWJUYnnHNV4Hdmu0UDnWZtdKYHGhFvf2gtI=";
   };
 
   build-system = [ setuptools ];
