From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.mypy-boto3-connect: 1.43.118 -> 1.43.119
Date: Tue, 27 Oct 2026 19:43:03 +0000
Message-ID: <579771.patch.2843bbf4ad39@nixpkgs.nixlore.dev>
In-Reply-To: <579771@nixpkgs.nixlore.dev>
References: <579771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579771/commits/2843bbf4ad39af4ffde9feae4eaa5f6f4c90d832
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d4bd9425e4d9..ede7218543a4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-3JYcWKFk0dKJg/qn+EBvxeAO5xh5PXCU3dTEWDr1oXI=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.43.118"
-      "sha256-oVvnxU28e3lEOlXOzftcDU9hxVNt5jWlNclA/SC8OGo=";
+    buildMypyBoto3Package "connect" "1.43.119"
+      "sha256-QfBTjDOnV5eN10KP9W1oOqn5BP+m5tjXOB/6tZA/HEs=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.43.79"
