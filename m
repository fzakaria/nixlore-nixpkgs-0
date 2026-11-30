From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packages.mypy-boto3-glue: 1.44.8 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:33 +0000
Message-ID: <595438.patch.471d564b20a1@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/471d564b20a1afee38366e30cb04a5c78b1cc20f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index df3f68153a64..1cca49118984 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -571,8 +571,8 @@ in
       "sha256-yufiM9kC85y57Ourp8P+1YZAgxeTOaClyaP++09xfVM=";
 
   mypy-boto3-glue =
-    buildMypyBoto3Package "glue" "1.44.8"
-      "sha256-kB/g7pDl5jJBlWmx9139+xijiWcvT7EWpKs4P8l9eMY=";
+    buildMypyBoto3Package "glue" "1.44.14"
+      "sha256-lGX7yXN5sVF7l2fM9OJBMKFh9bvM/KLvORv33kFBuNg=";
   mypy-boto3-grafana =
     buildMypyBoto3Package "grafana" "1.44.0"
       "sha256-Y7izWDvHFjzd1FaqzVaTohgDffB62ct1inGEJKQobhc=";
