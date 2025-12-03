From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] python312Packages.mypy-boto3-fsx: 1.41.0 -> 1.42.1
Date: Wed, 03 Dec 2025 11:33:55 +0000
Message-ID: <467456.patch.88b71d1231a4@nixpkgs.nixlore.dev>
In-Reply-To: <467456@nixpkgs.nixlore.dev>
References: <467456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467456/commits/88b71d1231a4251621eb56a01fa0827f06a45962
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2128efd8c781..d44d59255da0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -558,8 +558,8 @@ in
       "sha256-JacU0+evD+6uNfzub/BZGBR7YUB13zCWreIE5N1GYTU=";
 
   mypy-boto3-fsx =
-    buildMypyBoto3Package "fsx" "1.41.0"
-      "sha256-Ai+X0EWcJDTRx5YyYE2hbdqrum/uSWiy2Xczu+NL9rY=";
+    buildMypyBoto3Package "fsx" "1.42.1"
+      "sha256-/YqWvnbcMWLHERC0kuyy9pcrWXBmadBnmUhD0w3yTZY=";
 
   mypy-boto3-gamelift =
     buildMypyBoto3Package "gamelift" "1.41.0"
