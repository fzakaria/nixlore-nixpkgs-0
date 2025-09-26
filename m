From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_yaziPlugins.sudo:_0-unstable-2025-09-17_=E2=86=92_0?= =?utf-8?q?-unstable-2025-09-22?=
Date: Fri, 26 Sep 2025 17:35:46 +0000
Message-ID: <446412.patch.13b043b6ea5b@nixpkgs.nixlore.dev>
In-Reply-To: <446412@nixpkgs.nixlore.dev>
References: <446412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446412/commits/13b043b6ea5b900d705fea84d71a2e28df312482
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/sudo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
index d3d488bcdc9d..c895b5a30754 100644
--- a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "sudo.yazi";
-  version = "0-unstable-2025-09-17";
+  version = "0-unstable-2025-09-22";
 
   src = fetchFromGitHub {
     owner = "TD-Sky";
     repo = "sudo.yazi";
-    rev = "f35afcbe183c6017038f64b03fd42eef413efa33";
-    hash = "sha256-pgYHKLKqtpxRDaT+FyVFuh7tBJe7lUfy2LBJMPAtSqA=";
+    rev = "8148f9101d0aeb8eed5ba2b7e943d51963f14bd9";
+    hash = "sha256-old+I3UlgMWfG0HuKEdIkAO2/4KNRLAWj0l+lB9+aZU=";
   };
 
   meta = {
