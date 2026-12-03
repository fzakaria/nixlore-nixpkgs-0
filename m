From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.pyephember2: 0.4.12 -> 0.4.15
Date: Thu, 03 Dec 2026 01:25:23 +0000
Message-ID: <596878.patch.3abad1568d4c@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/3abad1568d4c94f2079b70e1b224029b3b81eac1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/roberty99/pyephember2/compare/0.4.12...0.4.15

Changelog: https://github.com/roberty99/pyephember2/releases/tag/0.4.15
---
 pkgs/development/python-modules/pyephember2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyephember2/default.nix b/pkgs/development/python-modules/pyephember2/default.nix
index 35af2f5e8da1..0a9e1c2a4e7c 100644
--- a/pkgs/development/python-modules/pyephember2/default.nix
+++ b/pkgs/development/python-modules/pyephember2/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyephember2";
-  version = "0.4.12";
+  version = "0.4.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "roberty99";
     repo = "pyephember2";
     tag = version;
-    hash = "sha256-R63Ts+1620QQOFF8o2/6CFNZi5jAeWTQkElgqZhNA7c=";
+    hash = "sha256-SfTiQ3lfVPNGMcLY+O68q9fFcFgFAvJs9DQHEwvHQIc=";
   };
 
   build-system = [ setuptools ];
