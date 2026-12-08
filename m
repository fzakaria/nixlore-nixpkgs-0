From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python3Packages.mypy-boto3-sts: 1.44.17 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:37 +0000
Message-ID: <599102.patch.be3b44a450fb@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/be3b44a450fb75f39d87327d10faf409f3beb46f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f81a24a3549d..c5158c5ec474 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1326,8 +1326,8 @@ in
       "sha256-bgVVnPSYEtiNPfPfeaDJQ9mYCis4q9rtjFbSicNMaus=";
 
   mypy-boto3-sts =
-    buildMypyBoto3Package "sts" "1.44.17"
-      "sha256-Omk1nofDpFH01bxg0OF76+42wcnI3m+OdGuBXc69YtI=";
+    buildMypyBoto3Package "sts" "1.44.20"
+      "sha256-GifkPS4zwPppAaSAvphLbTSgERtqgLsp4HeV4p7wWSc=";
 
   mypy-boto3-support =
     buildMypyBoto3Package "support" "1.44.6"
