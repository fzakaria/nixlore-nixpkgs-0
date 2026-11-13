From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] python3Packages.mypy-boto3-connect: 1.44.1 -> 1.44.2
Date: Fri, 13 Nov 2026 10:14:15 +0000
Message-ID: <587596.patch.75d724ba0556@nixpkgs.nixlore.dev>
In-Reply-To: <587596@nixpkgs.nixlore.dev>
References: <587596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587596/commits/75d724ba055634d5e1a8eed19a1edbcf301d174c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a3841d024e73..e1a150a810f7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-UhRUrwj+/kd3zRTPyK0kFiXeAq1r9G29Qntc+lQV8b0=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.44.1"
-      "sha256-2ahNtyh17pHNwa0xaGr0REWv3T0Hfy6ZTU3mjl9tzrY=";
+    buildMypyBoto3Package "connect" "1.44.2"
+      "sha256-XOIx5gxm/gGPVK8deFtKdGxZzTRYTovDQu+VVXqgp68=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.44.0"
