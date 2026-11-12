From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] python3Packages.mypy-boto3-acm-pca: 1.44.0 -> 1.44.1
Date: Thu, 12 Nov 2026 07:12:12 +0000
Message-ID: <587053.patch.7247da200ab4@nixpkgs.nixlore.dev>
In-Reply-To: <587053@nixpkgs.nixlore.dev>
References: <587053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587053/commits/7247da200ab4f312214edf2513ef81584cba5d01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3fb19cdd35ce..816370f20ed8 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -55,8 +55,8 @@ in
       "sha256-XqtK5TlfsVW/B8eAGmuGQCu0MT9g1AErvd+PFNkenyI=";
 
   mypy-boto3-acm-pca =
-    buildMypyBoto3Package "acm-pca" "1.44.0"
-      "sha256-l5ovX2iQacSSKHXbleQ9G3EpPBK/5ckTBapvpjLao6E=";
+    buildMypyBoto3Package "acm-pca" "1.44.1"
+      "sha256-SQQ8z+MwFzC40ng1jLqrVNAayHGw8SaKG27Ld3VPPUQ=";
 
   mypy-boto3-amp =
     buildMypyBoto3Package "amp" "1.44.0"
