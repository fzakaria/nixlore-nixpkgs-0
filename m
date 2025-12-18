From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] python3Packages.python-matter-server: 8.1.1 -> 8.1.2
Date: Thu, 18 Dec 2025 14:21:46 +0000
Message-ID: <472040.patch.b5c48db78c54@nixpkgs.nixlore.dev>
In-Reply-To: <472040@nixpkgs.nixlore.dev>
References: <472040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472040/commits/b5c48db78c540785f48259854bf3d182c2ed2a2d
X-GitHub-Login: Guruk13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/python-matter-server/compare/8.1.1...8.1.2

Changelog: https://github.com/home-assistant-libs/python-matter-server/releases/tag/8.1.2
---
 .../python-modules/python-matter-server/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
index 811cebe76442..25b8939309bf 100644
--- a/pkgs/development/python-modules/python-matter-server/default.nix
+++ b/pkgs/development/python-modules/python-matter-server/default.nix
@@ -36,13 +36,13 @@
 }:
 
 let
-  version = "8.1.1";
+  version = "8.1.2";
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "python-matter-server";
     tag = version;
-    hash = "sha256-vTJGe6OGFM+q9+iovsQMPwkrHNg2l4pw9BFEtSA/vmA=";
+    hash = "sha256-vnI57h/aesnaDYorq1PzcMCLmV0z0ZBJvMg4Nzh1Dtc=";
   };
 
   paaCerts = stdenvNoCC.mkDerivation rec {
