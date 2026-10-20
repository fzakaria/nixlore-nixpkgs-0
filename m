From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/22] python3Packages.mypy-boto3-codepipeline: 1.43.0 -> 1.43.115
Date: Tue, 20 Oct 2026 17:27:24 +0000
Message-ID: <576482.patch.3a62922b714f@nixpkgs.nixlore.dev>
In-Reply-To: <576482@nixpkgs.nixlore.dev>
References: <576482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576482/commits/3a62922b714f2368546dc53dd4e3d216f73024cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9062d92836d1..c7b8248a4a81 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -291,8 +291,8 @@ in
       "sha256-4N/7oY35YL5yhAJV48w6Gn3/vqy2D4i7YRVM4RrpFME=";
 
   mypy-boto3-codepipeline =
-    buildMypyBoto3Package "codepipeline" "1.43.0"
-      "sha256-NGqIXvyBN6ryi91iyVsCHiIP2YYWT10jfjymR2pVOfE=";
+    buildMypyBoto3Package "codepipeline" "1.43.115"
+      "sha256-U2bv1ADdMDuZbv/tfLnbEqp1dyoTYtljVhkTo/Dvkss=";
 
   mypy-boto3-codestar =
     buildMypyBoto3Package "codestar" "1.35.0"
