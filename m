From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.mypy-boto3-glacier: 1.43.0 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:55 +0000
Message-ID: <586486.patch.6314276cc55f@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/6314276cc55f8c516959aab83fd91856de33b241
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 23e77e85d0c2..410512a26192 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -563,8 +563,8 @@ in
       "sha256-NJZKouvHCPF5weMysc3MQJ4uiY8265p/oUZpT9PvEGE=";
 
   mypy-boto3-glacier =
-    buildMypyBoto3Package "glacier" "1.43.0"
-      "sha256-xywLVBOF2ZfCHFXrTSZmlWCrzOLkVW9elRSSiY86u60=";
+    buildMypyBoto3Package "glacier" "1.44.0"
+      "sha256-8YNelgWU/dkdSDQDKO/XfruiC2zFlb4CZjcfn/SFk7c=";
 
   mypy-boto3-globalaccelerator =
     buildMypyBoto3Package "globalaccelerator" "1.43.106"
