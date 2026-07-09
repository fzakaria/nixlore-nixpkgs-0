From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] python3Packages.mypy-boto3-connect: 1.43.39 -> 1.43.42
Date: Thu, 09 Jul 2026 10:38:24 +0000
Message-ID: <539944.patch.9012fdbb9cbc@nixpkgs.nixlore.dev>
In-Reply-To: <539944@nixpkgs.nixlore.dev>
References: <539944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539944/commits/9012fdbb9cbc1b8cfa877d26beef438677923651
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5f7ef4580d71..eda81a2890e3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-3JYcWKFk0dKJg/qn+EBvxeAO5xh5PXCU3dTEWDr1oXI=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.43.39"
-      "sha256-yu5th3IYwC4kGT/DnRy9A3MXR/XxxtpeQomeRQoD7ck=";
+    buildMypyBoto3Package "connect" "1.43.42"
+      "sha256-2frJs0hXT5eypva+1AyVZaDk8Aqq4Y0Kw04jso1hJDY=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.43.0"
