From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] python3Packages.mypy-boto3-ec2: 1.43.121 -> 1.43.124
Date: Thu, 05 Nov 2026 00:42:11 +0000
Message-ID: <583400.patch.0a15c99521e7@nixpkgs.nixlore.dev>
In-Reply-To: <583400@nixpkgs.nixlore.dev>
References: <583400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583400/commits/0a15c99521e7fa422cd7cc0e852ae7ee3b787c39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b7db841d2dc5..4250bdae34d9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-dXNkOcMonYrBh4yzeubd+v3mW42s9XpmpfvgbtgoJgY=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.43.121"
-      "sha256-Eu03q+Xyjg3Qz2k3UhU7VD2cATztLTXaJxFUG9Izb+0=";
+    buildMypyBoto3Package "ec2" "1.43.124"
+      "sha256-OIb/pr6Gt0pqPccO0qvuc92tsMR5q9Nvr4KyJZ/FTJQ=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.43.0"
