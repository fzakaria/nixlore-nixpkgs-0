From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.mypy-boto3-medialive: 1.44.19 -> 1.44.21
Date: Thu, 10 Dec 2026 07:41:31 +0000
Message-ID: <600207.patch.a85a967abb60@nixpkgs.nixlore.dev>
In-Reply-To: <600207@nixpkgs.nixlore.dev>
References: <600207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600207/commits/a85a967abb6097a2432ee7234169b4f15d1bbfc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f1f0f79bedd9..70ce7c1e7cb7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -862,8 +862,8 @@ in
       "sha256-lLC6zPtzuSf7AGFLQepf9GnXhAGfwesip0B+jcAA6gE=";
 
   mypy-boto3-medialive =
-    buildMypyBoto3Package "medialive" "1.44.19"
-      "sha256-mJ6viQAVzq7+Co3DehYSHUo7u7CFu8ePvQG6M5+rHLI=";
+    buildMypyBoto3Package "medialive" "1.44.21"
+      "sha256-YeTHiMRSb9Q4dJGwoV6lCnQE2GJvxrkVL+u572Ai5xI=";
 
   mypy-boto3-mediapackage =
     buildMypyBoto3Package "mediapackage" "1.44.0"
