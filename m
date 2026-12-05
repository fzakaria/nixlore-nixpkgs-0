From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.mypy-boto3-application-insights: 1.44.0 -> 1.44.19
Date: Sat, 05 Dec 2026 10:28:43 +0000
Message-ID: <597879.patch.6e848f8c4f09@nixpkgs.nixlore.dev>
In-Reply-To: <597879@nixpkgs.nixlore.dev>
References: <597879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597879/commits/6e848f8c4f090b1f2208ccc915b2adfe3d73d3b6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0b0649b6feca..5abc871f7b81 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -111,8 +111,8 @@ in
       "sha256-miQu4Y6egWNXvI57OPxk2T069LxQcEOkedIWJ//LQG8=";
 
   mypy-boto3-application-insights =
-    buildMypyBoto3Package "application-insights" "1.44.0"
-      "sha256-BTGmejwvF15bk7FXy+dtED23PFgFspFLsFcdFggsXL8=";
+    buildMypyBoto3Package "application-insights" "1.44.19"
+      "sha256-6sE6rT/6BWlHVjf6qDtZg9mbWpu9r3qCCOuPjH748mA=";
 
   mypy-boto3-applicationcostprofiler =
     buildMypyBoto3Package "applicationcostprofiler" "1.44.0"
