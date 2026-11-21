From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] python3Packages.mypy-boto3-devicefarm: 1.44.0 -> 1.44.8
Date: Sat, 21 Nov 2026 17:58:52 +0000
Message-ID: <591392.patch.9d82dc29995f@nixpkgs.nixlore.dev>
In-Reply-To: <591392@nixpkgs.nixlore.dev>
References: <591392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591392/commits/9d82dc29995feb079a06db8666ff45448ca5c669
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dd5d4603f473..6a71efdf3426 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -391,8 +391,8 @@ in
       "sha256-Yu4X4IMJylI7wfbbM7qf+fEqjASO4B7s4D2j8VQFtKk=";
 
   mypy-boto3-devicefarm =
-    buildMypyBoto3Package "devicefarm" "1.44.0"
-      "sha256-CHsIakj/plq1A2oxR0JivarVrBG9cZUiC7f2XYe8y9U=";
+    buildMypyBoto3Package "devicefarm" "1.44.8"
+      "sha256-xzD2rXeuoeERjQSxlqlJ9P4CDQ2mDXd+ZFqLKW7uMUw=";
 
   mypy-boto3-devops-guru =
     buildMypyBoto3Package "devops-guru" "1.44.0"
