From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.mypy-boto3-efs: 1.43.23 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:35 +0000
Message-ID: <586486.patch.3f192f16c7bd@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/3f192f16c7bd30cb46d566827129a8bafe0ee525
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f8e4b56876c8..78d79210d1b5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -463,8 +463,8 @@ in
       "sha256-tuQ3vJWTIELuNYlYeyGzWrcXJI/JUzjCCYzBfV/rVZ8=";
 
   mypy-boto3-efs =
-    buildMypyBoto3Package "efs" "1.43.23"
-      "sha256-11KpPRxGId76g/I4jXwMQ55kwGEQVsasgvMUXsiLbM4=";
+    buildMypyBoto3Package "efs" "1.44.0"
+      "sha256-zum8BQIQMFbSxnIjZr6OBJy8piuQg/55Tha1ICxprr4=";
 
   mypy-boto3-eks =
     buildMypyBoto3Package "eks" "1.43.119"
