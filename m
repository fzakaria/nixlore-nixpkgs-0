From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] python3Packages.mypy-boto3-polly: 1.44.0 -> 1.44.7
Date: Fri, 20 Nov 2026 14:04:19 +0000
Message-ID: <590871.patch.8b3aa6527647@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/8b3aa65276475c1672751c625e46bf2f127d8713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 030347074c43..5952abfaf8dd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1046,8 +1046,8 @@ in
       "sha256-wasYqLDwzNO40YGICPaSr+J4cHgdLv52VUIG2PoNK5s=";
 
   mypy-boto3-polly =
-    buildMypyBoto3Package "polly" "1.44.0"
-      "sha256-snR9LW0kOUCUUN0of3h+iifk2SxC86V0hUqQORC5Sng=";
+    buildMypyBoto3Package "polly" "1.44.7"
+      "sha256-+zbGELQaI3q+NT+KuVtbL2iJ7+HClfXtYemTxyPirIQ=";
 
   mypy-boto3-pricing =
     buildMypyBoto3Package "pricing" "1.44.0"
