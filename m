From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] python312Packages.mypy-boto3-qldb: 1.40.0 -> 1.40.16
Date: Mon, 25 Aug 2025 14:45:33 +0000
Message-ID: <436796.patch.2782a3373d6c@nixpkgs.nixlore.dev>
In-Reply-To: <436796@nixpkgs.nixlore.dev>
References: <436796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436796/commits/2782a3373d6c5d4468eaf25b23593f4643801c9e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1f7c2d90a072..959ae0bb21d4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1065,8 +1065,8 @@ rec {
       "sha256-6HufCNGwO9QsEJofZEWhyFwuGe5rA0hunAqudPXLw4o=";
 
   mypy-boto3-qldb =
-    buildMypyBoto3Package "qldb" "1.40.0"
-      "sha256-PHQpqhWY8k/HUbqnCafgzhAukaUo91Mir/DszBN8y7Q=";
+    buildMypyBoto3Package "qldb" "1.40.16"
+      "sha256-IaEZm5lbmuWg/Y6BHJ6ABKBPlQsvCCRIBkQk1xbc9PI=";
 
   mypy-boto3-qldb-session =
     buildMypyBoto3Package "qldb-session" "1.40.0"
