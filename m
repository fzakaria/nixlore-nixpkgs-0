From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python3Packages.mypy-boto3-connect: 1.43.119 -> 1.43.121
Date: Thu, 29 Oct 2026 19:47:36 +0000
Message-ID: <580653.patch.6cba3a8f64ad@nixpkgs.nixlore.dev>
In-Reply-To: <580653@nixpkgs.nixlore.dev>
References: <580653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580653/commits/6cba3a8f64ad18d895b85ed3cd0bd700e10b6e6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 68d98deb0a4c..fb680b6432a9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-3JYcWKFk0dKJg/qn+EBvxeAO5xh5PXCU3dTEWDr1oXI=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.43.119"
-      "sha256-QfBTjDOnV5eN10KP9W1oOqn5BP+m5tjXOB/6tZA/HEs=";
+    buildMypyBoto3Package "connect" "1.43.121"
+      "sha256-uKVtKzJdyiyDJPMXq8Ma5KsIorXhSiPSTs7urJx9WwM=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.43.79"
