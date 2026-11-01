From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlfluff: 4.4.0 -> 4.5.0
Date: Sun, 01 Nov 2026 05:48:35 +0000
Message-ID: <581657.patch.7b6262197528@nixpkgs.nixlore.dev>
In-Reply-To: <581657@nixpkgs.nixlore.dev>
References: <581657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581657/commits/7b6262197528e9db767a988268019de9e8812e69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlfluff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlfluff/package.nix b/pkgs/by-name/sq/sqlfluff/package.nix
index 842824c6b688..e9888a40f9c1 100644
--- a/pkgs/by-name/sq/sqlfluff/package.nix
+++ b/pkgs/by-name/sq/sqlfluff/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlfluff";
-  version = "4.4.0";
+  version = "4.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlfluff";
     repo = "sqlfluff";
     tag = finalAttrs.version;
-    hash = "sha256-Z58+idvOCmNMgfrMnd3wjudDb7BseOZk4ismbwXD57E=";
+    hash = "sha256-14oLCcH558F4TsvifXOrYDnMNS7LfX0yUW5+Sv/TEV8=";
   };
 
   pythonRelaxDeps = [ "click" ];
