From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.mypy-boto3-batch: 1.43.106 -> 1.43.127
Date: Tue, 10 Nov 2026 11:36:32 +0000
Message-ID: <586051.patch.f4eebdf1674d@nixpkgs.nixlore.dev>
In-Reply-To: <586051@nixpkgs.nixlore.dev>
References: <586051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586051/commits/f4eebdf1674d9b885ff4a712e246bd6a3a45978d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a356070200af..9098a78ebeec 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -163,8 +163,8 @@ in
       "sha256-EMl1KCe3/wEmsfTPgMbzDWo1V+NakqzhZJRPYNadeZQ=";
 
   mypy-boto3-batch =
-    buildMypyBoto3Package "batch" "1.43.106"
-      "sha256-0PBpqvgwL5UXHAbs4s8FBBN9vFbZPsimv2yJbyjqJxs=";
+    buildMypyBoto3Package "batch" "1.43.127"
+      "sha256-sWN40ZIvAXi/HRuJ94f1v0VEvvS/Zsi8h3fjoMU+Sfo=";
 
   mypy-boto3-billingconductor =
     buildMypyBoto3Package "billingconductor" "1.43.99"
