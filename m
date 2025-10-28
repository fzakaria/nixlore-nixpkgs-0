From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python312Packages.mypy-boto3-shield: 1.40.17 -> 1.40.60
Date: Tue, 28 Oct 2025 00:09:31 +0000
Message-ID: <456331.patch.5af5decc489f@nixpkgs.nixlore.dev>
In-Reply-To: <456331@nixpkgs.nixlore.dev>
References: <456331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456331/commits/5af5decc489f022b3b6db99bb519b2f5a9370cea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 60f2728e5079..2d4887159328 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1257,8 +1257,8 @@ in
       "sha256-e5n43zgh7Eo0CO6p3m3hC86lk5eAT9gBS8aluLFYORM=";
 
   mypy-boto3-shield =
-    buildMypyBoto3Package "shield" "1.40.17"
-      "sha256-nQ2tvjrYiAvx/NH7u0F+Ys15hYfQz4sVERpw9IH2RQQ=";
+    buildMypyBoto3Package "shield" "1.40.60"
+      "sha256-BHmfR+Kx9ZT/xbcXbBrYcraFKPbhZ+uc/1c+IQBiVLk=";
 
   mypy-boto3-signer =
     buildMypyBoto3Package "signer" "1.40.55"
