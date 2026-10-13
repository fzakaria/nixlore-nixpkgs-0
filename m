From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.mypy-boto3-omics: 1.43.90 -> 1.43.112
Date: Tue, 13 Oct 2026 06:41:12 +0000
Message-ID: <573508.patch.f035e6fa1a6a@nixpkgs.nixlore.dev>
In-Reply-To: <573508@nixpkgs.nixlore.dev>
References: <573508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573508/commits/f035e6fa1a6a25c12bb9e53207afcba675a5d8a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d6a2f50e9e9f..b4c4c5926e9d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -962,8 +962,8 @@ in
       "sha256-BUl/wnJKR3TB1YsTCLrJdEoH9Lz8DZ6H94STOOX8gkQ=";
 
   mypy-boto3-omics =
-    buildMypyBoto3Package "omics" "1.43.90"
-      "sha256-+gOTCID2Ls2G3YIcw7Us8n3yieOaUDJ2U7W/fzKSDic=";
+    buildMypyBoto3Package "omics" "1.43.112"
+      "sha256-A7iR0zZm97UZ8FMYd+EMe6ESWDZddF+3n/vsJQ9/0fg=";
 
   mypy-boto3-opensearch =
     buildMypyBoto3Package "opensearch" "1.43.110"
