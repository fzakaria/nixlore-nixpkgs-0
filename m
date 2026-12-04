From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mypy-boto3-networkmanager: 1.44.14 -> 1.44.18
Date: Fri, 04 Dec 2026 07:53:08 +0000
Message-ID: <597387.patch.cbf0046108fb@nixpkgs.nixlore.dev>
In-Reply-To: <597387@nixpkgs.nixlore.dev>
References: <597387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597387/commits/cbf0046108fb015234dce3f8c65bc18f78253d78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 05c892935a18..dc6844fcd672 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -950,8 +950,8 @@ in
       "sha256-lKzsPiAYMs1+qFynl8xNFYAjgpUcNrpSPdmtSZw0IDs=";
 
   mypy-boto3-networkmanager =
-    buildMypyBoto3Package "networkmanager" "1.44.14"
-      "sha256-kqR2hA0vdJMnzaewaHGt1+DaqwGx6GfLKTd/DFaAA20=";
+    buildMypyBoto3Package "networkmanager" "1.44.18"
+      "sha256-sV21PUtMS+GVS4/9nuPPOt7tmnQCRv8P/r/7TNNux70=";
 
   mypy-boto3-nimble =
     buildMypyBoto3Package "nimble" "1.35.0"
