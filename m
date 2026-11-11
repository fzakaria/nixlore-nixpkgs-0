From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.mypy-boto3-grafana: 1.43.115 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:58 +0000
Message-ID: <586486.patch.c83a756cd50e@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/c83a756cd50e916927bb6131a6e4183086d19744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3eafab382d11..9f247a1cdba2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -574,8 +574,8 @@ in
     buildMypyBoto3Package "glue" "1.44.0"
       "sha256-1HldhpB+mSlE0TehvKlgsMxT6lUKRgGdrGu9t2tDuZc=";
   mypy-boto3-grafana =
-    buildMypyBoto3Package "grafana" "1.43.115"
-      "sha256-n7khY8t0w6f8zs1e2TYOGzi+Xn+l6mqA0LusWljvTDU=";
+    buildMypyBoto3Package "grafana" "1.44.0"
+      "sha256-Y7izWDvHFjzd1FaqzVaTohgDffB62ct1inGEJKQobhc=";
 
   mypy-boto3-greengrass =
     buildMypyBoto3Package "greengrass" "1.43.0"
