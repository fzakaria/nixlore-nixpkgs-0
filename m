From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/67] python312Packages.mypy-boto3-signer: 1.40.0 -> 1.40.18
Date: Tue, 26 Aug 2025 20:55:40 +0000
Message-ID: <437266.patch.3db51c82b43d@nixpkgs.nixlore.dev>
In-Reply-To: <437266@nixpkgs.nixlore.dev>
References: <437266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437266/commits/3db51c82b43d83a50a0d4dd77a91b3143dd049ba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5d4059a4069a..c35103a94ccf 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1261,8 +1261,8 @@ rec {
       "sha256-nQ2tvjrYiAvx/NH7u0F+Ys15hYfQz4sVERpw9IH2RQQ=";
 
   mypy-boto3-signer =
-    buildMypyBoto3Package "signer" "1.40.0"
-      "sha256-S77EdSxEfJn5CzxzBWjxzSY1zttBnS/pPQ2NWKFQM6k=";
+    buildMypyBoto3Package "signer" "1.40.18"
+      "sha256-1SQFGuDDU8MkciZtGjkLhY0zFyIPkwvgYXJLoYEK1oI=";
 
   mypy-boto3-simspaceweaver =
     buildMypyBoto3Package "simspaceweaver" "1.40.16"
