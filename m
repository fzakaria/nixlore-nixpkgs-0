From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.mypy-boto3-sts: 1.44.7 -> 1.44.17
Date: Thu, 03 Dec 2026 07:52:21 +0000
Message-ID: <596949.patch.3478a568bce9@nixpkgs.nixlore.dev>
In-Reply-To: <596949@nixpkgs.nixlore.dev>
References: <596949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596949/commits/3478a568bce96a158944c453b2f135102e19740a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4f04302857f2..05c892935a18 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1326,8 +1326,8 @@ in
       "sha256-WlOyKZoXsncOjsoSVckNkR1xeRf0Ff7NiYYTpyCbs6E=";
 
   mypy-boto3-sts =
-    buildMypyBoto3Package "sts" "1.44.7"
-      "sha256-9QmqA/VYaY+O7Jxin5KMHOXsTddFlmiTK72qPrMHZaQ=";
+    buildMypyBoto3Package "sts" "1.44.17"
+      "sha256-Omk1nofDpFH01bxg0OF76+42wcnI3m+OdGuBXc69YtI=";
 
   mypy-boto3-support =
     buildMypyBoto3Package "support" "1.44.6"
