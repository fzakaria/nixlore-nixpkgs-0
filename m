From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.mypy-boto3-dataexchange: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:12 +0000
Message-ID: <586486.patch.aa1d9d35db31@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/aa1d9d35db31588fe3164692b3495504675ebd92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5df8faf608bd..fdcfc2f14912 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -371,8 +371,8 @@ in
       "sha256-PgH6PmMLrYLMhEiYhvFJXwvc3rWuGGb6bZP7LshxP/Y=";
 
   mypy-boto3-dataexchange =
-    buildMypyBoto3Package "dataexchange" "1.43.0"
-      "sha256-OPnECfEDg+3xeJVSRN61zMJcKvDfPWvcS0elJNEG1jM=";
+    buildMypyBoto3Package "dataexchange" "1.44.0"
+      "sha256-L4ghjLUYPnNJTzrp1q0ABzOlpsdV/qv3qqF6RFCHAOU=";
 
   mypy-boto3-datapipeline =
     buildMypyBoto3Package "datapipeline" "1.43.0"
