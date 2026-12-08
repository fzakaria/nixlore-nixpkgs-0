From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pbs-installer: 2026.01.27 -> 2026.12.01
Date: Tue, 08 Dec 2026 18:30:55 +0000
Message-ID: <599524.patch.aa6c83c8617f@nixpkgs.nixlore.dev>
In-Reply-To: <599524@nixpkgs.nixlore.dev>
References: <599524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599524/commits/aa6c83c8617fdd3a6d4224bcdd19c5a684106135
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frostming/pbs-installer/compare/2026.01.27...2026.12.01

Changelog: https://github.com/frostming/pbs-installer/releases/tag/2026.12.01
---
 pkgs/development/python-modules/pbs-installer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pbs-installer/default.nix b/pkgs/development/python-modules/pbs-installer/default.nix
index 11a67b9c9734..983c7fdac6eb 100644
--- a/pkgs/development/python-modules/pbs-installer/default.nix
+++ b/pkgs/development/python-modules/pbs-installer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pbs-installer";
-  version = "2026.01.27";
+  version = "2026.12.01";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frostming";
     repo = "pbs-installer";
     tag = version;
-    hash = "sha256-aQ/GuskXKBpc1H6vtaBA3hZiPKip/2Kev/hbMcB9Y1E=";
+    hash = "sha256-gixZC5Cleb78jMmXXJ7sRkfRqgwghYdJ1gHUXfKt6EE=";
   };
 
   build-system = [ pdm-backend ];
