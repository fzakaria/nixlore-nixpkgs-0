From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.mypy-boto3-es: 1.44.0 -> 1.44.13
Date: Sat, 28 Nov 2026 08:17:42 +0000
Message-ID: <594489.patch.165f169865c1@nixpkgs.nixlore.dev>
In-Reply-To: <594489@nixpkgs.nixlore.dev>
References: <594489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594489/commits/165f169865c1e0a5b76131fc50b491c34c4b0b9e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c922701255f9..edafa45a0dff 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -511,8 +511,8 @@ in
       "sha256-q3GVLGdqADJYU+AnzerX2JFrILqe4uTlxBMubr7OJ9M=";
 
   mypy-boto3-es =
-    buildMypyBoto3Package "es" "1.44.0"
-      "sha256-F8Y5qtAVUw9va8MH7B/+r9lS5uxxA5cuzPJBj2iTsLo=";
+    buildMypyBoto3Package "es" "1.44.13"
+      "sha256-W3SIA/S5ktIN7vVXnhf4sY2ng8+HTyTWPgFQPCH+460=";
 
   mypy-boto3-events =
     buildMypyBoto3Package "events" "1.44.0"
