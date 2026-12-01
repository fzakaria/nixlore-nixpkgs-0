From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.mypy-boto3-connect: 1.44.7 -> 1.44.15
Date: Tue, 01 Dec 2026 07:51:09 +0000
Message-ID: <595994.patch.0d366c825c22@nixpkgs.nixlore.dev>
In-Reply-To: <595994@nixpkgs.nixlore.dev>
References: <595994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595994/commits/0d366c825c2242862713d8187bdbdaa87396915e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4014342f75ff..3ea2f39d4079 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-/2LcLw4BMuZiq3tkMOhBYreupKRyPKW9p2clPd9cPL8=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.44.7"
-      "sha256-TFQufv5rM+s9rM/Udr9uK6lhBhIp9XQxDLeqdbzTjY8=";
+    buildMypyBoto3Package "connect" "1.44.15"
+      "sha256-Z5Ta0wM37q4FNWJ60onFmlrQlrlCLZZDcY3GrboKIoY=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.44.5"
