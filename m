From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] python3Packages.mypy-boto3-guardduty: 1.44.0 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:18 +0000
Message-ID: <587596.patch.958789485719@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/9587894857190af90fba976a0b045bb657b5e331
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d2c5aecdaccb..2e224cdbd0b5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -590,8 +590,8 @@ in
       "sha256-jrDKEzVbWw7yMV42xcFga9AiFvpFnGWSMWptsLUZUG8=";
 
   mypy-boto3-guardduty =
-    buildMypyBoto3Package "guardduty" "1.44.0"
-      "sha256-dalgFZg9c4SVcb0EvbWlginW1CaMWWLGqDYB2EGWKjk=";
+    buildMypyBoto3Package "guardduty" "1.44.2"
+      "sha256-KBj7GVTPGu/ohl6KMe7ZltV20nHmw/4xsZIoYzQrwzk=";
 
   mypy-boto3-health =
     buildMypyBoto3Package "health" "1.44.0"
