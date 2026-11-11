From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.mypy-boto3-forecastquery: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:51 +0000
Message-ID: <586486.patch.78e292c3284a@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/78e292c3284af3acda6e888bcc4f195bdad7471c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7d2c142ff7d2..c75d9a7ef899 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -547,8 +547,8 @@ in
       "sha256-qnBIjfKjwKIJuZq9RlEK2BA1iDtHyMSIwklsxIHIDlo=";
 
   mypy-boto3-forecastquery =
-    buildMypyBoto3Package "forecastquery" "1.43.0"
-      "sha256-i22wXb7ln99O04Ks/goZ9TV+GEDKmtCXekHw+umTBzk=";
+    buildMypyBoto3Package "forecastquery" "1.44.0"
+      "sha256-jeJqwOiO3N3+0l89gwLY9gMN5MjS8oTv96y0FSgJddc=";
 
   mypy-boto3-frauddetector =
     buildMypyBoto3Package "frauddetector" "1.43.0"
