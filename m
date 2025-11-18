From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python312Packages.mypy-boto3-ec2: 1.40.74 -> 1.40.75
Date: Tue, 18 Nov 2025 11:54:30 +0000
Message-ID: <462869.patch.5fa7053c0cda@nixpkgs.nixlore.dev>
In-Reply-To: <462869@nixpkgs.nixlore.dev>
References: <462869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462869/commits/5fa7053c0cdadb6d8c2a68f1d940216e87bac2b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5b083f807952..b1c9d6b27453 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -446,8 +446,8 @@ in
       "sha256-eKwS+FXicnxiHr2aTDG+ih6kDxQ24NLCkI9XPt2LjvQ=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.40.74"
-      "sha256-CTHuETlYrvIhaRTCBIJ86wKAnEZ88XXDWo6U8qWK+MI=";
+    buildMypyBoto3Package "ec2" "1.40.75"
+      "sha256-l8j8LKlEVTHQxII2ZkeA1wfN6i45jNX6Ocyt0EE35xQ=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.40.57"
