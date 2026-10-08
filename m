From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] python3Packages.mypy-boto3-guardduty: 1.43.106 -> 1.43.110
Date: Thu, 08 Oct 2026 05:40:51 +0000
Message-ID: <571617.patch.f7148c68b0f2@nixpkgs.nixlore.dev>
In-Reply-To: <571617@nixpkgs.nixlore.dev>
References: <571617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571617/commits/f7148c68b0f2ed512845ee8e362e766cacfaa8b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 74b90b660927..6badedac517e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -590,8 +590,8 @@ in
       "sha256-+DDeD9YWo98meLZU2Mzu5AE0S7HFg6kfxeUWUh9XcQA=";
 
   mypy-boto3-guardduty =
-    buildMypyBoto3Package "guardduty" "1.43.106"
-      "sha256-CwJHIk9zxgHWBrVyPjWbt1qnnHBsLMdImmq7mEoNq9k=";
+    buildMypyBoto3Package "guardduty" "1.43.110"
+      "sha256-sk9+8OYnAztrT/ky1+IJaZFbZZEYFluvqOSE0nOvUm4=";
 
   mypy-boto3-health =
     buildMypyBoto3Package "health" "1.43.107"
