From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.mypy-boto3-s3control: 1.44.5 -> 1.44.14
Date: Mon, 30 Nov 2026 07:29:38 +0000
Message-ID: <595438.patch.56264497a630@nixpkgs.nixlore.dev>
In-Reply-To: <595438@nixpkgs.nixlore.dev>
References: <595438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595438/commits/56264497a63046cc9dfecf4769e0708f5f853da1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fb04401abd0d..dd60afee54fa 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1162,8 +1162,8 @@ in
       "sha256-Wrc41agax3wmKC/f/5Hj3U735N0o3HQVOGQ5RvJIaz0=";
 
   mypy-boto3-s3control =
-    buildMypyBoto3Package "s3control" "1.44.5"
-      "sha256-DCacG4XOoIsMxUqqLasT0pmss1KVSaSIKmzHAS2q1no=";
+    buildMypyBoto3Package "s3control" "1.44.14"
+      "sha256-tc01FMnV+PL1SdmFK9Ps6L4JvPipjRyJYQHnku0N8PA=";
 
   mypy-boto3-s3outposts =
     buildMypyBoto3Package "s3outposts" "1.44.0"
