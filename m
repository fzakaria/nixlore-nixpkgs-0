From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] python3Packages.mypy-boto3-inspector2: 1.44.0 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:05 +0000
Message-ID: <589811.patch.f67fdc1061e9@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/f67fdc1061e95743ca2f2a5b12faac54d2e2ab67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c7753b3597a3..c03e88f9d353 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -622,8 +622,8 @@ in
       "sha256-vb/GJXHTedWJecZWILJzAObi5GCpLRnSuu0MmQcx51o=";
 
   mypy-boto3-inspector2 =
-    buildMypyBoto3Package "inspector2" "1.44.0"
-      "sha256-LKf5+ZKnDKrCvQf/2x4y8BlOdB4EN364yTcLQCAyH5A=";
+    buildMypyBoto3Package "inspector2" "1.44.5"
+      "sha256-d7blJEeZl6yq/+6loo4IZljfqWqhnvPQquDKUYNiQnI=";
 
   mypy-boto3-internetmonitor =
     buildMypyBoto3Package "internetmonitor" "1.44.0"
