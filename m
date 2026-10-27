From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.mypy-boto3-lightsail: 1.43.117 -> 1.43.119
Date: Tue, 27 Oct 2026 19:43:08 +0000
Message-ID: <579771.patch.28627e634172@nixpkgs.nixlore.dev>
In-Reply-To: <579771@nixpkgs.nixlore.dev>
References: <579771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579771/commits/28627e6341728166fa9f4d8686702f651c05bb61
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 46a2818dbcc6..47fd68ce9ac1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -798,8 +798,8 @@ in
       "sha256-LKXGGLE2ONJ1vthSqCnz8TGiFcQNm7SaGel51JOXkTk=";
 
   mypy-boto3-lightsail =
-    buildMypyBoto3Package "lightsail" "1.43.117"
-      "sha256-ERBof5VP8T8vJJAWlv1I2EEbdBgQMcF5nXSwlwuKTe0=";
+    buildMypyBoto3Package "lightsail" "1.43.119"
+      "sha256-SKbuJxvI0eLrnO9PSL5V+1q4c6V+UOjZEcbsD++MVsQ=";
 
   mypy-boto3-location =
     buildMypyBoto3Package "location" "1.43.0"
