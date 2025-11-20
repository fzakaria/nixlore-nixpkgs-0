From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python312Packages.mypy-boto3-fsx: 1.40.64 -> 1.41.0
Date: Thu, 20 Nov 2025 13:42:48 +0000
Message-ID: <463479.patch.cda91fef997b@nixpkgs.nixlore.dev>
In-Reply-To: <463479@nixpkgs.nixlore.dev>
References: <463479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463479/commits/cda91fef997b27b8bcb7156d3f358a720e254ee4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 660aeb8d7801..7a72747ae733 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -558,8 +558,8 @@ in
       "sha256-JacU0+evD+6uNfzub/BZGBR7YUB13zCWreIE5N1GYTU=";
 
   mypy-boto3-fsx =
-    buildMypyBoto3Package "fsx" "1.40.64"
-      "sha256-b3G9urLiNhC/8SnEqRBTlm/ns1vi7KtVqZzZ2U8G6kw=";
+    buildMypyBoto3Package "fsx" "1.41.0"
+      "sha256-Ai+X0EWcJDTRx5YyYE2hbdqrum/uSWiy2Xczu+NL9rY=";
 
   mypy-boto3-gamelift =
     buildMypyBoto3Package "gamelift" "1.40.54"
