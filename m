From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cli-ui: 0.18.0 -> 0.19.0
Date: Sun, 24 Aug 2025 09:46:09 +0000
Message-ID: <436415.patch.c9ec96dce909@nixpkgs.nixlore.dev>
In-Reply-To: <436415@nixpkgs.nixlore.dev>
References: <436415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436415/commits/c9ec96dce90982da58fcd056e2a27bda1278d15f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cli-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cli-ui/default.nix b/pkgs/development/python-modules/cli-ui/default.nix
index fa9a78883590..902e7ea3f108 100644
--- a/pkgs/development/python-modules/cli-ui/default.nix
+++ b/pkgs/development/python-modules/cli-ui/default.nix
@@ -11,7 +11,7 @@
 }:
 buildPythonPackage rec {
   pname = "cli-ui";
-  version = "0.18.0";
+  version = "0.19.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8.1";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "your-tools";
     repo = "python-cli-ui";
     tag = "v${version}";
-    hash = "sha256-kEML+V15bjSMoSf2NFc48A0ADsZ3nagllBpEXesMccc=";
+    hash = "sha256-BLc55LkVQwZ18V/fD/lBYw6jgchE8n0ijDTSr8/Jkdk=";
   };
 
   pythonRelaxDeps = [ "tabulate" ];
