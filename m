From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] python3Packages.mypy-boto3-networkmanager: 1.44.4 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:09 +0000
Message-ID: <589811.patch.f18f13daadf1@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/f18f13daadf170ef2b20046115fa19d46aa93984
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2812778c48a1..e500b76ea4b9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -950,8 +950,8 @@ in
       "sha256-Czw5+Tl3x6jP8X9J2yVczCkJsjwJvrg+6VUR2uNXsX8=";
 
   mypy-boto3-networkmanager =
-    buildMypyBoto3Package "networkmanager" "1.44.4"
-      "sha256-fEVoe1dOW87autGbCmqtB4KSgJFmI+3xX5OWasugAQ4=";
+    buildMypyBoto3Package "networkmanager" "1.44.5"
+      "sha256-hrCC8Uov9lB0dFW8gdMx76EHv5n0aTB99OKtrxsAFGs=";
 
   mypy-boto3-nimble =
     buildMypyBoto3Package "nimble" "1.35.0"
