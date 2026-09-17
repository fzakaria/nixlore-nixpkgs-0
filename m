From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox-pure: 0-unstable-2026-07-29 -> 0-unstable-2026-09-15
Date: Thu, 17 Sep 2026 16:25:09 +0000
Message-ID: <564278.patch.c9a3740c2fbe@nixpkgs.nixlore.dev>
In-Reply-To: <564278@nixpkgs.nixlore.dev>
References: <564278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564278/commits/c9a3740c2fbe5407ffff28088b33d4d3d128bf36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index 7822a4f70829..a59557cd755a 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-07-29";
+  version = "0-unstable-2026-09-15";
 
   src = fetchFromGitHub {
     owner = "schellingb";
     repo = "dosbox-pure";
-    rev = "7f6e8fb7385fa446d1444d671063268520bf9b54";
-    hash = "sha256-w1LSyDvUPo5Owa0JCtXkEmdlqIzrk1pnpuwOlncMYJc=";
+    rev = "73e03aa145e0549ed4d5a20f8e65532714da33f5";
+    hash = "sha256-0X15trbBZWxguG8ZfeSRtEx0cYYUkiNeDWOFad4KlQw=";
   };
 
   hardeningDisable = [ "format" ];
