From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.mypy-boto3-s3control: 1.43.90 -> 1.43.127
Date: Tue, 10 Nov 2026 11:36:37 +0000
Message-ID: <586051.patch.3d3a35b4e130@nixpkgs.nixlore.dev>
In-Reply-To: <586051@nixpkgs.nixlore.dev>
References: <586051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586051/commits/3d3a35b4e1302d8410efb8fccf23318bc45dd886
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2a6a11d4f9cd..6d0dd8bd3cdf 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1162,8 +1162,8 @@ in
       "sha256-cxGV8VgwaZo24p08irspGLzNNYfrLtyyM/gEaWeJMnk=";
 
   mypy-boto3-s3control =
-    buildMypyBoto3Package "s3control" "1.43.90"
-      "sha256-k5prXdPyZ1Lz9zlnD311TeYpg97MPK5EWy5pWQ58k5U=";
+    buildMypyBoto3Package "s3control" "1.43.127"
+      "sha256-boGYqhn8XzNaFTkCf5UWHJb0bMRtmL6agH1OQW8D124=";
 
   mypy-boto3-s3outposts =
     buildMypyBoto3Package "s3outposts" "1.43.0"
