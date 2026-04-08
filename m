From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] python3Packages.mypy-boto3-outposts: 1.42.3 -> 1.42.85
Date: Wed, 08 Apr 2026 10:16:14 +0000
Message-ID: <507847.patch.e7d5a765dec7@nixpkgs.nixlore.dev>
In-Reply-To: <507847@nixpkgs.nixlore.dev>
References: <507847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507847/commits/e7d5a765dec7fd1d4b99928328b6efbfb804757c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 33e342a192ad..7129261845eb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -990,8 +990,8 @@ in
       "sha256-+t1Mh2gV7wu5YAFzp0jABFUC6/8P/FHMnBCHilIFXac=";
 
   mypy-boto3-outposts =
-    buildMypyBoto3Package "outposts" "1.42.3"
-      "sha256-4+T+yIICXzW6IX90M8y5eOL8jT9r0cJhxeI94SxX6vE=";
+    buildMypyBoto3Package "outposts" "1.42.85"
+      "sha256-SB07dOhPo1fFcd+9N9al/tYG1GV8NQcwz8W4d61i65c=";
 
   mypy-boto3-panorama =
     buildMypyBoto3Package "panorama" "1.42.3"
