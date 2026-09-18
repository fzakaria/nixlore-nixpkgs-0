From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python3Packages.mypy-boto3-sesv2: 1.43.86 -> 1.43.97
Date: Fri, 18 Sep 2026 06:52:46 +0000
Message-ID: <564460.patch.5a9629bfdc8c@nixpkgs.nixlore.dev>
In-Reply-To: <564460@nixpkgs.nixlore.dev>
References: <564460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564460/commits/5a9629bfdc8c2abe3a6c0bfa0923d99ab2c839d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c3b7772d3738..ac9f022ef11d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1250,8 +1250,8 @@ in
       "sha256-JO9Mm6dTJuFnbyRzuSaPpT2lvDNaSUMlspWgeH+bt5M=";
 
   mypy-boto3-sesv2 =
-    buildMypyBoto3Package "sesv2" "1.43.86"
-      "sha256-L/UudSinoZd88xoNdyIGqiKZiZyNe37q9vqNzteIqSQ=";
+    buildMypyBoto3Package "sesv2" "1.43.97"
+      "sha256-7SFgIdgy4iSLua815QPUqefHq+EMMu47fCIOB+/ZnzU=";
 
   mypy-boto3-shield =
     buildMypyBoto3Package "shield" "1.43.0"
