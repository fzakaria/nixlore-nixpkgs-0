From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] python3Packages.mypy-boto3-organizations: 1.44.3 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:33 +0000
Message-ID: <599102.patch.ae4fa9df647c@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/ae4fa9df647c21170143a5ba0a785d03642df0eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 955018ba82da..b0ce2cbf868b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -982,8 +982,8 @@ in
       "sha256-JEuEjo0htTuDCZx2nNJK2Zq59oSUqkMf4BrNamerfVk=";
 
   mypy-boto3-organizations =
-    buildMypyBoto3Package "organizations" "1.44.3"
-      "sha256-uhLN9Qf9tFcsxNtVkBVlmN1rRwKxYNO7vWmL4WXF1Hk=";
+    buildMypyBoto3Package "organizations" "1.44.20"
+      "sha256-lanJDQwCenJ9hguiqxDrrkbYfH8vhutwwCfCQ3WeZT0=";
 
   mypy-boto3-osis =
     buildMypyBoto3Package "osis" "1.44.0"
