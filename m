From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_sudo:_0-unstable-2025-02-08_=E2=86=92_0-unstable-20?= =?utf-8?q?25-09-17?=
Date: Thu, 18 Sep 2025 03:17:57 +0000
Message-ID: <443940.patch.ca22f5ba3cd5@nixpkgs.nixlore.dev>
In-Reply-To: <443940@nixpkgs.nixlore.dev>
References: <443940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443940/commits/ca22f5ba3cd5c6549f47ae4d4963135d460a0b72
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/sudo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
index cdcfaa332cbd..d3d488bcdc9d 100644
--- a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "sudo.yazi";
-  version = "0-unstable-2025-02-08";
+  version = "0-unstable-2025-09-17";
 
   src = fetchFromGitHub {
     owner = "TD-Sky";
     repo = "sudo.yazi";
-    rev = "af70636fbcf30ef17f77c5ffcfcbf1342c554be1";
-    hash = "sha256-IvTBAhZrbrNJ5nsLxr35V0ntQw89yXUdoU9ashbflYY=";
+    rev = "f35afcbe183c6017038f64b03fd42eef413efa33";
+    hash = "sha256-pgYHKLKqtpxRDaT+FyVFuh7tBJe7lUfy2LBJMPAtSqA=";
   };
 
   meta = {
