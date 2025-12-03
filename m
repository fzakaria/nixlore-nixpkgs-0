From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] python312Packages.mypy-boto3-savingsplans: 1.41.0 -> 1.42.1
Date: Wed, 03 Dec 2025 11:34:05 +0000
Message-ID: <467456.patch.fcfe268e523f@nixpkgs.nixlore.dev>
In-Reply-To: <467456@nixpkgs.nixlore.dev>
References: <467456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467456/commits/fcfe268e523fbb180130c57c363302dafae19689
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 996d7c7d2704..47386cb432e1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1201,8 +1201,8 @@ in
       "sha256-1TLdkhntzL/HGW4J59LmY31Fw2r4erY5mJdwSPQNnos=";
 
   mypy-boto3-savingsplans =
-    buildMypyBoto3Package "savingsplans" "1.41.0"
-      "sha256-sgQHWERejYF7Zezuh8FvvuPK5TwS1bvKCgZ/iU5r1SM=";
+    buildMypyBoto3Package "savingsplans" "1.42.1"
+      "sha256-vmIsNIj3WoxR+tcslIg+P89dNa1ZOPNX1IxWwFaOtDM=";
 
   mypy-boto3-scheduler =
     buildMypyBoto3Package "scheduler" "1.41.0"
