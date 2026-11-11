From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.mypy-boto3-iot-data: 1.43.17 -> 1.44.0
Date: Wed, 11 Nov 2026 00:07:13 +0000
Message-ID: <586486.patch.64b5e32e3708@nixpkgs.nixlore.dev>
In-Reply-To: <586486@nixpkgs.nixlore.dev>
References: <586486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586486/commits/64b5e32e3708f25b500b1d80b5fa6c7b2965fa73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0c9043aa2226..40459d437d54 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -634,8 +634,8 @@ in
       "sha256-aYobupi/fVHCqe40ukUzjTcut92Bp0L+FpmUEQvfBgo=";
 
   mypy-boto3-iot-data =
-    buildMypyBoto3Package "iot-data" "1.43.17"
-      "sha256-ZFp6f51JV8wTk6CBNLdl4lNkEy4xA027zxfYQdCICa0=";
+    buildMypyBoto3Package "iot-data" "1.44.0"
+      "sha256-CcEjMJaou/oeTt7CyLb4FlwJP+qfpd1NLO1Vt/ahXvo=";
 
   mypy-boto3-iot-jobs-data =
     buildMypyBoto3Package "iot-jobs-data" "1.43.0"
