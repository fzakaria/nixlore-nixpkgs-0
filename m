From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pbs-installer: 2025.08.14 -> 2025.08.28
Date: Sat, 23 Aug 2025 07:26:08 +0000
Message-ID: <436103.patch.372cfd1b078b@nixpkgs.nixlore.dev>
In-Reply-To: <436103@nixpkgs.nixlore.dev>
References: <436103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436103/commits/372cfd1b078b3c66aa7a579a6a939e32036cf341
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/frostming/pbs-installer/releases/tag/2025.08.18
https://github.com/frostming/pbs-installer/releases/tag/2025.08.27
https://github.com/frostming/pbs-installer/releases/tag/2025.08.28

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/python-modules/pbs-installer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pbs-installer/default.nix b/pkgs/development/python-modules/pbs-installer/default.nix
index f3da5c4e861d..dacdfb97513b 100644
--- a/pkgs/development/python-modules/pbs-installer/default.nix
+++ b/pkgs/development/python-modules/pbs-installer/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pbs-installer";
-  version = "2025.08.14";
+  version = "2025.08.28";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "frostming";
     repo = "pbs-installer";
     tag = version;
-    hash = "sha256-DIYoVKQ3FuZGuOWSWPRo8urrF8DN6lrAXmfQ5bT+LL8=";
+    hash = "sha256-BiFG1ROW/qfbmuGJfn9Dbg+DGJS+hLdoVaUQiob6qQg=";
   };
 
   build-system = [ pdm-backend ];
