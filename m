From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] python3Packages.mypy-boto3-resourcegroupstaggingapi: 1.44.0 -> 1.44.1
Date: Thu, 12 Nov 2026 07:12:33 +0000
Message-ID: <587053.patch.83314e427469@nixpkgs.nixlore.dev>
In-Reply-To: <587053@nixpkgs.nixlore.dev>
References: <587053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587053/commits/83314e427469964af5c042e80bd6cac1f4c42d83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 99bcfbeaea85..778e19b8d859 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1118,8 +1118,8 @@ in
       "sha256-5HKbZ8DTWQud1bgm+xBz6g8KRDyAMd3DASIk6pJIw2U=";
 
   mypy-boto3-resourcegroupstaggingapi =
-    buildMypyBoto3Package "resourcegroupstaggingapi" "1.44.0"
-      "sha256-CCupFzkOdlJcXqHQaBYq2IqgTxdjEpL1cDkpi/YZK/E=";
+    buildMypyBoto3Package "resourcegroupstaggingapi" "1.44.1"
+      "sha256-WwBeRP6ZxmtlN1aYSB0kBRhydyIdZji7K7BPldoDQjM=";
 
   mypy-boto3-robomaker =
     buildMypyBoto3Package "robomaker" "1.40.59"
