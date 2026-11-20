From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] python3Packages.mypy-boto3-sesv2: 1.44.0 -> 1.44.6
Date: Fri, 20 Nov 2026 14:04:25 +0000
Message-ID: <590871.patch.ebeb167814f9@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/ebeb167814f9bfcdd21679ab8cad2c3ff0420ea4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 97359a9f7872..b6ece0a2f008 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1250,8 +1250,8 @@ in
       "sha256-2FLaNkeV7GzVh9cV/kwhpb668Cxg49Gk5pqt1XT5lg8=";
 
   mypy-boto3-sesv2 =
-    buildMypyBoto3Package "sesv2" "1.44.0"
-      "sha256-YMIFaQlwLFdhp0iTzbNl5th4G3Yk0Mr4YGSknmkYiP0=";
+    buildMypyBoto3Package "sesv2" "1.44.6"
+      "sha256-+TFNHICGYAYVX+c4SBCADW2XT3vPNCcFnqAo+5YhS7M=";
 
   mypy-boto3-shield =
     buildMypyBoto3Package "shield" "1.44.1"
