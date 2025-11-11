From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python312Packages.mypy-boto3-braket: 1.40.60 -> 1.40.70
Date: Tue, 11 Nov 2025 07:37:16 +0000
Message-ID: <460595.patch.886932911a66@nixpkgs.nixlore.dev>
In-Reply-To: <460595@nixpkgs.nixlore.dev>
References: <460595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460595/commits/886932911a66aa510532246a0829364bee40e706
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 83e2153675af..c8bfe3dfbd61 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -174,8 +174,8 @@ in
       "sha256-gikBABSlCcQfBSh8jyIYdN7iyTncBRZoVPQ1UnVbwRU=";
 
   mypy-boto3-braket =
-    buildMypyBoto3Package "braket" "1.40.60"
-      "sha256-7jhrDR3DTXGFZhfzmBgpL66+qk/3XtYM7Kdp5KgYzrc=";
+    buildMypyBoto3Package "braket" "1.40.70"
+      "sha256-WlYQkLAOLDwWOSCGiL0oWWSqQnMT08Rul60gb/5a6qk=";
 
   mypy-boto3-budgets =
     buildMypyBoto3Package "budgets" "1.40.59"
