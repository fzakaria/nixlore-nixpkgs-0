From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaralyzer: 1.0.6 -> 1.0.9
Date: Wed, 10 Sep 2025 19:59:50 +0000
Message-ID: <441871.patch.3f5d189720f5@nixpkgs.nixlore.dev>
In-Reply-To: <441871@nixpkgs.nixlore.dev>
References: <441871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441871/commits/3f5d189720f55f126957794ee5d7bcc211ee1868
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/michelcrypt4d4mus/yaralyzer/releases/tag/v1.0.9
https://github.com/michelcrypt4d4mus/yaralyzer/compare/refs/tags/v1.0.6...refs/tags/v1.0.9
---
 pkgs/by-name/ya/yaralyzer/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ya/yaralyzer/package.nix b/pkgs/by-name/ya/yaralyzer/package.nix
index c6e488308fea..147cab043273 100644
--- a/pkgs/by-name/ya/yaralyzer/package.nix
+++ b/pkgs/by-name/ya/yaralyzer/package.nix
@@ -6,21 +6,16 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "yaralyzer";
-  version = "1.0.6";
+  version = "1.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "michelcrypt4d4mus";
     repo = "yaralyzer";
     tag = "v${version}";
-    hash = "sha256-zaC33dlwjMNvvXnxqrEJvk3Umh+4hYsbDWoW6n6KmCk=";
+    hash = "sha256-OGMvDPwR4WFINKJpoP242Xhi3mhDzrUypClVGgIIHJI=";
   };
 
-  pythonRelaxDeps = [
-    "python-dotenv"
-    "rich"
-  ];
-
   build-system = with python3.pkgs; [
     poetry-core
   ];
