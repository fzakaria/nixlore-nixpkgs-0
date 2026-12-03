From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.mypy-boto3-budgets: 1.44.0 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:16 +0000
Message-ID: <596949.patch.b14485c8bd98@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/b14485c8bd98b386e7cff6da35f45d3a14b90952
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3e22e758326a..648084cc6ad9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -175,8 +175,8 @@ in
       "sha256-cYRWpMF4qCfTKptVywTExN+NL5jRtJfh04nYKKkKRl0=";
 
   mypy-boto3-budgets =
-    buildMypyBoto3Package "budgets" "1.44.0"
-      "sha256-Kki3EhUWb/k7TgciMzVC4i56srCL51GFV9BlRhVewLY=";
+    buildMypyBoto3Package "budgets" "1.44.17"
+      "sha256-ZuDvUlW7lq2xDsmo+EKK16EMimODDF+Z7pr5S9aaoy8=";
 
   mypy-boto3-ce =
     buildMypyBoto3Package "ce" "1.44.7"
