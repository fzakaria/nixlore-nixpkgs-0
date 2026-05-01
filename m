From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.mypy-boto3-eks: 1.43.0 -> 1.43.1
Date: Fri, 01 May 2026 07:54:40 +0000
Message-ID: <515333.patch.57b5928f2308@nixpkgs.nixlore.dev>
In-Reply-To: <515333@nixpkgs.nixlore.dev>
References: <515333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515333/commits/57b5928f23080487a38b4440bfc5294c94c77e16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 89136255e265..e5d7bb44607b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -467,8 +467,8 @@ in
       "sha256-R5CFa1FuJ/b361hpJx0c83RI0ZI2Vk3oflTP2CP6WsI=";
 
   mypy-boto3-eks =
-    buildMypyBoto3Package "eks" "1.43.0"
-      "sha256-GH1+EVxXPMZWHDbpi6D9Xucz0tlPucjRvjDKd7wR4b8=";
+    buildMypyBoto3Package "eks" "1.43.1"
+      "sha256-ZC5DCPPLUWIEV9mVAtG/DBhrdIawwrtMBCY/DGB6MvM=";
 
   mypy-boto3-elastic-inference =
     buildMypyBoto3Package "elastic-inference" "1.36.0"
