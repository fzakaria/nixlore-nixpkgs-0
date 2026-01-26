From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.furo: 2025.07.19 -> 2025.12.19
Date: Mon, 26 Jan 2026 21:27:48 +0000
Message-ID: <484157.patch.87473d4a9b44@nixpkgs.nixlore.dev>
In-Reply-To: <484157@nixpkgs.nixlore.dev>
References: <484157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484157/commits/87473d4a9b446aebaebc7bfef9231faca659ce53
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/furo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
index f676a9b0b979..811e68e67f6d 100644
--- a/pkgs/development/python-modules/furo/default.nix
+++ b/pkgs/development/python-modules/furo/default.nix
@@ -18,7 +18,7 @@
 
 let
   pname = "furo";
-  version = "2025.07.19";
+  version = "2025.12.19";
   # version on pypi doesn't have month & day padded with 0
   pypiVersion =
     let
@@ -38,7 +38,7 @@ let
     owner = "pradyunsg";
     repo = "furo";
     tag = version;
-    hash = "sha256-pIF5zrh5YbkuSkrateEB/tDULSNbeVn2Qx+Fm3nOYGE=";
+    hash = "sha256-s9CQXmHI3PoXbB24e8rUd9ip02UZTjPHP4Ar6hV3mUc=";
   };
 
   web-bin =
@@ -49,7 +49,7 @@ let
         format = "wheel";
         dist = "py3";
         python = "py3";
-        hash = "sha256-veqGmCLf0rSU6oTAlzk3410Vda8Ii2chopx/eHityeM=";
+        hash = "sha256-uw6tUwn5UAEwZlomvuh2k8Qc5Nvf+GTb+2sNrkZz0k8=";
       };
     in
     runCommand "${pname}-web-bin"
