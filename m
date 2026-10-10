From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.mypy-boto3-health: 1.43.107 -> 1.43.110
Date: Sat, 10 Oct 2026 07:44:47 +0000
Message-ID: <572376.patch.3841fade2f7d@nixpkgs.nixlore.dev>
In-Reply-To: <572376@nixpkgs.nixlore.dev>
References: <572376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572376/commits/3841fade2f7d65f05f4578354ee0b77c0937ab78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6badedac517e..b7af1aeb902e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -594,8 +594,8 @@ in
       "sha256-sk9+8OYnAztrT/ky1+IJaZFbZZEYFluvqOSE0nOvUm4=";
 
   mypy-boto3-health =
-    buildMypyBoto3Package "health" "1.43.107"
-      "sha256-uJn2bbgmG2jQEppJuwcYyvaedAzwzrY6otdtSUcCxXA=";
+    buildMypyBoto3Package "health" "1.43.110"
+      "sha256-lMuA+23Z31SjeJLA8yR3U8KgbM7eDcyG3V1UcpQUC+o=";
 
   mypy-boto3-healthlake =
     buildMypyBoto3Package "healthlake" "1.43.83"
