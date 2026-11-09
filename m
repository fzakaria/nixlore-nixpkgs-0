From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python3Packages.mypy-boto3-athena: 1.43.0 -> 1.43.126
Date: Mon, 09 Nov 2026 07:41:33 +0000
Message-ID: <585300.patch.f1d8278b1f4c@nixpkgs.nixlore.dev>
In-Reply-To: <585300@nixpkgs.nixlore.dev>
References: <585300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585300/commits/f1d8278b1f4c2847a8397bd23c16d4df7c818444
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0ea314f6932d..6fabcf5e360d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -139,8 +139,8 @@ in
       "sha256-yVYalO7e/czfc2dsoN2aEypJQMCPclY/Gvo799FYBsU=";
 
   mypy-boto3-athena =
-    buildMypyBoto3Package "athena" "1.43.0"
-      "sha256-0+/67dkC+suDivd53hHJ+d1D8Kg2ZxRJvUS0EUaZjXE=";
+    buildMypyBoto3Package "athena" "1.43.126"
+      "sha256-4PRmvhoRbjP8YL0Gw+arGJ+dbYk8wNDwX/3UjkOaRbA=";
 
   mypy-boto3-auditmanager =
     buildMypyBoto3Package "auditmanager" "1.43.23"
