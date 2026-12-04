From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox-pure: 0-unstable-2026-11-07 -> 0-unstable-2026-12-04
Date: Fri, 04 Dec 2026 18:42:45 +0000
Message-ID: <597603.patch.839a1ced6ce8@nixpkgs.nixlore.dev>
In-Reply-To: <597603@nixpkgs.nixlore.dev>
References: <597603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597603/commits/839a1ced6ce8721b6cb69bdd22a8b6d4d93646f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index ca4386b7e1dd..6107357c98d2 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-11-07";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromCodeberg {
     owner = "schelling";
     repo = "dosbox-pure";
-    rev = "9cccfa21cb117edf94fbcd1a26b2dee8b12db598";
-    hash = "sha256-jA9ZPqykpcrexrjVXpKnB27n5mSH98EUJK6cTI44F3s=";
+    rev = "50152c7aca3e70b5e891b3ebe036aaa925556a3e";
+    hash = "sha256-4DctniDAY+Z2VQmhajkgTR2rE+0NbMcGEqlnVmOGEj8=";
   };
 
   hardeningDisable = [ "format" ];
