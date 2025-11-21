From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] python312Packages.mypy-boto3-lakeformation: 1.41.0 -> 1.41.1
Date: Fri, 21 Nov 2025 15:54:18 +0000
Message-ID: <463790.patch.a8f711663946@nixpkgs.nixlore.dev>
In-Reply-To: <463790@nixpkgs.nixlore.dev>
References: <463790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463790/commits/a8f711663946045f83f97d46c822739c5f5eecfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9d61fabc66ad..1005469eb0a9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -765,8 +765,8 @@ in
       "sha256-Wp0iq5lAgQwm96krIGpPzHUSHS8DbRtr+uFC15WCm6o=";
 
   mypy-boto3-lakeformation =
-    buildMypyBoto3Package "lakeformation" "1.41.0"
-      "sha256-EajE0a6k9p6XTui6nruNCzN0Ot5z4xS5ZL9bGfkb9AE=";
+    buildMypyBoto3Package "lakeformation" "1.41.1"
+      "sha256-cj73uXbKmtsTh2l5qBv14RFAmnTgr04JLQK9EyJhjSA=";
 
   mypy-boto3-lambda =
     buildMypyBoto3Package "lambda" "1.41.0"
