From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonrpc-async: 2.1.3 -> 2.2.0
Date: Sun, 29 Nov 2026 11:24:41 +0000
Message-ID: <594988.patch.4a37162a3599@nixpkgs.nixlore.dev>
In-Reply-To: <594988@nixpkgs.nixlore.dev>
References: <594988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594988/commits/4a37162a35995ce9afd6e5366c5a218060b0e95d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpc-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpc-async/default.nix b/pkgs/development/python-modules/jsonrpc-async/default.nix
index 39c607b43aa5..075527fb1e3c 100644
--- a/pkgs/development/python-modules/jsonrpc-async/default.nix
+++ b/pkgs/development/python-modules/jsonrpc-async/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "jsonrpc-async";
-  version = "2.1.3";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emlove";
     repo = "jsonrpc-async";
     tag = version;
-    hash = "sha256-WcO2mj5QYZTMnFTNo1ABgpJPxM+GREVIf+z9viFDJHM=";
+    hash = "sha256-x/Ug6TVrkgySNFoGaKzUIGyphogdfVD9GVlg7z0upl8=";
   };
 
   build-system = [ setuptools ];
