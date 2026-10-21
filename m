From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] python3Packages.mypy-boto3-cloudwatch: 1.43.115 -> 1.43.116
Date: Wed, 21 Oct 2026 09:29:21 +0000
Message-ID: <576752.patch.76f34a1ba446@nixpkgs.nixlore.dev>
In-Reply-To: <576752@nixpkgs.nixlore.dev>
References: <576752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576752/commits/76f34a1ba446f4d9dc5ad0dd9f5a43f055975e51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ca5b70fff8fd..7ccc6389a8dc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -255,8 +255,8 @@ in
       "sha256-PVskBSuwqSfNybHDtLLfVpDG0dwR/Q1LhrHz1imsR8A=";
 
   mypy-boto3-cloudwatch =
-    buildMypyBoto3Package "cloudwatch" "1.43.115"
-      "sha256-2VHiYXq0EoKAKcEhUyAyAW9oiyfiTd/2hBdmSiCRfDU=";
+    buildMypyBoto3Package "cloudwatch" "1.43.116"
+      "sha256-pjyubGUIH5S3HYWFG54ViGRv5PkBPJIp4LBhg9pIjzo=";
 
   mypy-boto3-codeartifact =
     buildMypyBoto3Package "codeartifact" "1.43.0"
