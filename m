From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.mypy-boto3-globalaccelerator: 1.43.106 -> 1.44.0
Date: Wed, 11 Nov 2026 00:06:56 +0000
Message-ID: <586486.patch.617eca7a7591@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/617eca7a75913fc8406374ca22e2d2e0dca50798
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 410512a26192..e3c161ff5eae 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -567,8 +567,8 @@ in
       "sha256-8YNelgWU/dkdSDQDKO/XfruiC2zFlb4CZjcfn/SFk7c=";
 
   mypy-boto3-globalaccelerator =
-    buildMypyBoto3Package "globalaccelerator" "1.43.106"
-      "sha256-wf3aeGNU4zu7+6Y3ajm2y8gqRcVaWkZHk/QVK2/1TW0=";
+    buildMypyBoto3Package "globalaccelerator" "1.44.0"
+      "sha256-UCaI9cKccZukd4zSGKqt2/RVVgnyPjKRDtDY1SmXZO0=";
 
   mypy-boto3-glue =
     buildMypyBoto3Package "glue" "1.43.127"
