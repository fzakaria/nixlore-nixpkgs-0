From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.infrared-protocols: 10.5.0 -> 10.8.0
Date: Thu, 03 Dec 2026 01:25:08 +0000
Message-ID: <596878.patch.fdcc8e478002@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/fdcc8e478002a59f8e53aa9dd166a01b18b60c24
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/infrared-protocols/compare/10.5.0...10.8.0

Changelog: https://github.com/home-assistant-libs/infrared-protocols/releases/tag/10.8.0
---
 .../development/python-modules/infrared-protocols/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/infrared-protocols/default.nix b/pkgs/development/python-modules/infrared-protocols/default.nix
index b7b1b712060a..d8d4fab4aa74 100644
--- a/pkgs/development/python-modules/infrared-protocols/default.nix
+++ b/pkgs/development/python-modules/infrared-protocols/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "infrared-protocols";
-  version = "10.5.0";
+  version = "10.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "infrared-protocols";
     tag = finalAttrs.version;
-    hash = "sha256-DLs+jqQWZ3wsp+DZQLBWSBgGR4iljijKtpPK5tSExoo=";
+    hash = "sha256-K8g4FTAmzkEn5DRRIgN7GprbQ/Y48gYvhEDCi2KftO4=";
   };
 
   postPatch = ''
