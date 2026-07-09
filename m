From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] python3Packages.mypy-boto3-ec2: 1.43.42 -> 1.43.43
Date: Thu, 09 Jul 2026 10:38:34 +0000
Message-ID: <539944.patch.a0e382853f8f@nixpkgs.nixlore.dev>
In-Reply-To: <539944@nixpkgs.nixlore.dev>
References: <539944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539944/commits/a0e382853f8f185dda45cadb0c4942530d837ecf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 22305b2af0ef..f7eb01505c77 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-dXNkOcMonYrBh4yzeubd+v3mW42s9XpmpfvgbtgoJgY=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.43.42"
-      "sha256-7Z42WHnCYm5lCBSAUOMjHBtE4n4aQnVXZMPyvhoxS50=";
+    buildMypyBoto3Package "ec2" "1.43.43"
+      "sha256-S3gWPq+pTKmx5td0D/c78hRjAzhQ+U+vpb6wKWG0cF0=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.43.0"
