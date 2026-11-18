From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] python3Packages.mypy-boto3-securityhub: 1.44.3 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:13 +0000
Message-ID: <589811.patch.8345b8d60bbe@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/8345b8d60bbe7528a9f60c9c1cab4c11bd0de92f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e081842bcbfd..d3992458ee31 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1218,8 +1218,8 @@ in
       "sha256-KYvP/b/4W/Xb4C/3tETyr/RhEODX/+VynOii8zxWz6U=";
 
   mypy-boto3-securityhub =
-    buildMypyBoto3Package "securityhub" "1.44.3"
-      "sha256-OmTaZsfviziqKtloLLi7KEHglUPjKecBAynV6jvNWdI=";
+    buildMypyBoto3Package "securityhub" "1.44.5"
+      "sha256-IWctq/wvc1OjSYb8xjd1/Jz+4kBJO8wExOJs8lFT84U=";
 
   mypy-boto3-securitylake =
     buildMypyBoto3Package "securitylake" "1.44.0"
