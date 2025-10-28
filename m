From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python312Packages.mypy-boto3-workmailmessageflow: 1.40.20 -> 1.40.60
Date: Tue, 28 Oct 2025 00:09:43 +0000
Message-ID: <456331.patch.47b39cbca112@nixpkgs.nixlore.dev>
In-Reply-To: <456331@nixpkgs.nixlore.dev>
References: <456331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456331/commits/47b39cbca112277e61df0db8dedaf4b8cac66635
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index cfd275c1d337..d82843089cdf 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1421,8 +1421,8 @@ in
       "sha256-S5/42kRGzK1BTxE8Sp6XY93kljykbQK0YYCwQM+sJxY=";
 
   mypy-boto3-workmailmessageflow =
-    buildMypyBoto3Package "workmailmessageflow" "1.40.20"
-      "sha256-wOW0p/aZvOe3zQc9eIAirP4NmiVUUSxIeUwEIWbK4Eo=";
+    buildMypyBoto3Package "workmailmessageflow" "1.40.60"
+      "sha256-tdinxlqaJt7S2m87xb82AlSB+FgrKSuFZKcGIfbNnUs=";
 
   mypy-boto3-workspaces =
     buildMypyBoto3Package "workspaces" "1.40.57"
