From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python3Packages.mypy-boto3-keyspaces: 1.43.110 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:29 +0000
Message-ID: <586486.patch.cfa0fc0d93b8@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/cfa0fc0d93b87dac42a950009d5919a257f4033a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 241960483bb2..2bfbbd788d02 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -722,8 +722,8 @@ in
       "sha256-TmOFmaP2IL92P+YDcxOErHWYQ3kmoDM8Wsi/iqQP4z4=";
 
   mypy-boto3-keyspaces =
-    buildMypyBoto3Package "keyspaces" "1.43.110"
-      "sha256-X/1VIwIRo/kTs6dU79xG/+P8mcnfJUjBAXYEzPsI2QY=";
+    buildMypyBoto3Package "keyspaces" "1.44.0"
+      "sha256-ELKk5u6tkz7+/e3/0JvTxEEMKNMXuKGXe7CS60K4AO0=";
 
   mypy-boto3-kinesis =
     buildMypyBoto3Package "kinesis" "1.43.101"
