From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gurobipy: 13.0.3 -> 14.0.0
Date: Sun, 29 Nov 2026 20:08:59 +0000
Message-ID: <595200.patch.114a559b9dd8@nixpkgs.nixlore.dev>
In-Reply-To: <595200@nixpkgs.nixlore.dev>
References: <595200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595200/commits/114a559b9dd8e8cedbcac4e368a20fa937465dc8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gurobipy/default.nix            | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gurobipy/default.nix b/pkgs/development/python-modules/gurobipy/default.nix
index 93306d072f31..2991d64081e0 100644
--- a/pkgs/development/python-modules/gurobipy/default.nix
+++ b/pkgs/development/python-modules/gurobipy/default.nix
@@ -17,12 +17,12 @@ let
   };
   platform = platforms.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
   hashes = {
-    cp313-aarch64-darwin = "sha256-Zcp6DNHl7VfIDmE/NVCcCuqsFUTRdwW3P5pXB9QOJYg=";
-    cp313-aarch64-linux = "sha256-OnyM8RjyOB7J+A8ZkNUy6tZ9YfW7wL5Pl3/p6wzW/EE=";
-    cp313-x86_64-linux = "sha256-1U6n9B3/NRgCDBpiQPo++PiuMHcEC04eRF/mmiOemMo=";
-    cp314-aarch64-darwin = "sha256-RtVy4e9eOdrPu6JjqTPL4S/6dWgQWz5D7YE1NH2GYi4=";
-    cp314-aarch64-linux = "sha256-9woHRqVAX3sLO2kYilaWIcIoyQ9t/6JiGeR7gtyPTok=";
-    cp314-x86_64-linux = "sha256-wuh9n7Upf6JgpiZmpn8p2L6TkCeQXNo1PKG2IEchLog=";
+    cp313-aarch64-darwin = "sha256-whVkGjTXzm6X9ubXGM6LueOO7KtY69nNDht49YlaqKE=";
+    cp313-aarch64-linux = "sha256-rLg1wHTrpH85ouDfs6APrpQhp0/OPTvuR30cq5MrjA0=";
+    cp313-x86_64-linux = "sha256-Yv8FPesZUU5SFl8nAkG7OiLK6/3OczxfjUUwbUE0RJc=";
+    cp314-aarch64-darwin = "sha256-cpsqiNmb09LftXkjaNFte8C9BDupI/jroZtGafJa8jU=";
+    cp314-aarch64-linux = "sha256-C5WVZbD0lLmyyzuAhYEKWI4u7aZnqtlkdqWCmhGrMgI=";
+    cp314-x86_64-linux = "sha256-pFRA5L+5Rhxg0vDWI0d+TxjQOrdG/ie0dvmjdAMVIgw=";
   };
   hash =
     hashes."${pyShortVersion}-${stdenv.system}"
@@ -30,7 +30,7 @@ let
 in
 buildPythonPackage rec {
   pname = "gurobipy";
-  version = "13.0.3";
+  version = "14.0.0";
   inherit format;
 
   src = fetchPypi {
