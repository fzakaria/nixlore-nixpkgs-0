From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mypy-boto3-cloudwatch: 1.44.2 -> 1.44.13
Date: Sat, 28 Nov 2026 08:17:41 +0000
Message-ID: <594489.patch.0fd1a29df929@nixpkgs.nixlore.dev>
In-Reply-To: <594489@nixpkgs.nixlore.dev>
References: <594489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594489/commits/0fd1a29df929474b21aa4a4cbeb7449c3bb3fbd2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9eab9076e51d..c922701255f9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -255,8 +255,8 @@ in
       "sha256-1RNAeYb7FCFWUvoqEFtvUISy82n8WlR0jbINBmfpoyY=";
 
   mypy-boto3-cloudwatch =
-    buildMypyBoto3Package "cloudwatch" "1.44.2"
-      "sha256-B1bVh1W8fVq3/MvUjv0I+3cxtoG9MO56COTgZdIl0HE=";
+    buildMypyBoto3Package "cloudwatch" "1.44.13"
+      "sha256-pjunMf+YG68gZG+2imYOKUsWnnzdz45TU8GYZKX2z1U=";
 
   mypy-boto3-codeartifact =
     buildMypyBoto3Package "codeartifact" "1.44.0"
