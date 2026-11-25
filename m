From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mypy-boto3-globalaccelerator: 1.44.0 -> 1.44.11
Date: Wed, 25 Nov 2026 10:50:56 +0000
Message-ID: <592982.patch.79c3bfaf4fe6@nixpkgs.nixlore.dev>
In-Reply-To: <592982@nixpkgs.nixlore.dev>
References: <592982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592982/commits/79c3bfaf4fe6f6bd5c490597ddd84fbdcc836e7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9889740445fb..ee1fdc111a4b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -567,8 +567,8 @@ in
       "sha256-8YNelgWU/dkdSDQDKO/XfruiC2zFlb4CZjcfn/SFk7c=";
 
   mypy-boto3-globalaccelerator =
-    buildMypyBoto3Package "globalaccelerator" "1.44.0"
-      "sha256-UCaI9cKccZukd4zSGKqt2/RVVgnyPjKRDtDY1SmXZO0=";
+    buildMypyBoto3Package "globalaccelerator" "1.44.11"
+      "sha256-yufiM9kC85y57Ourp8P+1YZAgxeTOaClyaP++09xfVM=";
 
   mypy-boto3-glue =
     buildMypyBoto3Package "glue" "1.44.8"
