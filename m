From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mypy-boto3-rds: 1.44.13 -> 1.44.18
Date: Fri, 04 Dec 2026 07:53:09 +0000
Message-ID: <597387.patch.1575a8c2de31@nixpkgs.nixlore.dev>
In-Reply-To: <597387@nixpkgs.nixlore.dev>
References: <597387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597387/commits/1575a8c2de313717046dd70117d9f3c88927b48d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dc6844fcd672..8d2cf4766988 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1082,8 +1082,8 @@ in
       "sha256-yAT9fUuhMoLJCmdK+7dsOcSwSwhgxiGsMhRNL+SqL7Q=";
 
   mypy-boto3-rds =
-    buildMypyBoto3Package "rds" "1.44.13"
-      "sha256-iBhx9UR577ENC4WbCsu6sWdh+PLKf1XUqx6xlv+QDK0=";
+    buildMypyBoto3Package "rds" "1.44.18"
+      "sha256-DRTHGZbE3S4+UomvFqyE+maWNVPE0lck6WeJiGf82i0=";
 
   mypy-boto3-rds-data =
     buildMypyBoto3Package "rds-data" "1.44.0"
