From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] python3Packages.mypy-boto3-neptune: 1.44.0 -> 1.44.6
Date: Fri, 20 Nov 2026 14:04:18 +0000
Message-ID: <590871.patch.2284d81692eb@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/2284d81692eb65ba13491ac30f25cddd1d8123fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index be9c7c17a0c0..030347074c43 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -938,8 +938,8 @@ in
       "sha256-/LpodSUS6Ry7zrh0Uk8sT48gMi8LH3CH0LcS3NFNzjg=";
 
   mypy-boto3-neptune =
-    buildMypyBoto3Package "neptune" "1.44.0"
-      "sha256-IfWfeGzVJrmEl2hF5vy9ZThiStDVh2hGJ+LuQR6KWnY=";
+    buildMypyBoto3Package "neptune" "1.44.6"
+      "sha256-U3BERcEfQE2ITy1xmIB9xnhLvPscKHoetnIRk5Ib6uA=";
 
   mypy-boto3-neptunedata =
     buildMypyBoto3Package "neptunedata" "1.44.0"
