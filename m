From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python312Packages.mypy-boto3-identitystore: 1.41.0 -> 1.42.3
Date: Fri, 05 Dec 2025 14:38:02 +0000
Message-ID: <468128.patch.07388bc30a56@nixpkgs.nixlore.dev>
In-Reply-To: <468128@nixpkgs.nixlore.dev>
References: <468128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468128/commits/07388bc30a56f8b89db4bde6caa7521a7e14b432
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 76f07f13e8a6..7cb08d139c5c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -609,8 +609,8 @@ in
       "sha256-Ha75FFv3QmeZetRqX4CtjVTvtuQxiIe5ohao2qFYJ74=";
 
   mypy-boto3-identitystore =
-    buildMypyBoto3Package "identitystore" "1.41.0"
-      "sha256-WsohLrGnt4ZMcOEdjbjK5057XeLwZ0ujbJD8AqajxW8=";
+    buildMypyBoto3Package "identitystore" "1.42.3"
+      "sha256-6Gq7zphConwwzuBGtzPR5Id/QGJEvjIVLbzj3OI1YPU=";
 
   mypy-boto3-imagebuilder =
     buildMypyBoto3Package "imagebuilder" "1.41.1"
