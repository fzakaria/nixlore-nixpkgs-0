From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] python3Packages.mypy-boto3-lambda: 1.44.3 -> 1.44.4
Date: Tue, 17 Nov 2026 08:47:03 +0000
Message-ID: <589403.patch.4a22c0561bbd@nixpkgs.nixlore.dev>
In-Reply-To: <589403@nixpkgs.nixlore.dev>
References: <589403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589403/commits/4a22c0561bbd5dd2d37be1767788ca6b7a26f59a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a96b041d05e1..abf519f97674 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -766,8 +766,8 @@ in
       "sha256-kE1xY1aY4Z1DKIV6qflz1Jl+P0oDSQTJReIKzq/+fus=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.44.3"
-      "sha256-HSk+Ew0P/VExW7YOe0faxkn96/KXSO+X/gNLMim1qdE=";
+    buildMypyBoto3Package "lambda" "1.44.4"
+      "sha256-t2lnthZ7W+ZUN5hQB0KU1cqVu5nTgJQGVBU9kdCMqDI=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.44.0"
