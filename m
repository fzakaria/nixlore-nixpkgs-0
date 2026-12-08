From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.mypy-boto3-groundstation: 1.44.19 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:31 +0000
Message-ID: <599102.patch.535576d1e8f0@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/535576d1e8f093db3cd98d5304195f2addde3713
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d1fb67326628..ea43058fc55d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -586,8 +586,8 @@ in
       "sha256-l0ldyKL0+O+TJt+Zy6ya+YWkvqrEknp7+tXgCP8nqt8=";
 
   mypy-boto3-groundstation =
-    buildMypyBoto3Package "groundstation" "1.44.19"
-      "sha256-eGqa9L/+Y6/UapDwRsktFTzvtZftyF5FKODViewcHYs=";
+    buildMypyBoto3Package "groundstation" "1.44.20"
+      "sha256-LDDeNLyITl/vrPEQcecZJl84VY2P0Frddn1Txd8DTFs=";
 
   mypy-boto3-guardduty =
     buildMypyBoto3Package "guardduty" "1.44.2"
