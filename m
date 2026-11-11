From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.mypy-boto3-es: 1.43.127 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:45 +0000
Message-ID: <586486.patch.5ea2425f0b19@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/5ea2425f0b198d4e28447569909fa5b1ea446642
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f24d072259da..c465c285b0d4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -511,8 +511,8 @@ in
       "sha256-q3GVLGdqADJYU+AnzerX2JFrILqe4uTlxBMubr7OJ9M=";
 
   mypy-boto3-es =
-    buildMypyBoto3Package "es" "1.43.127"
-      "sha256-27qvyeJapDu9OdTBHj2S+NR+Q9j0m/pXjoK3z2+S1HM=";
+    buildMypyBoto3Package "es" "1.44.0"
+      "sha256-F8Y5qtAVUw9va8MH7B/+r9lS5uxxA5cuzPJBj2iTsLo=";
 
   mypy-boto3-events =
     buildMypyBoto3Package "events" "1.43.102"
