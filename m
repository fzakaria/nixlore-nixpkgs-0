From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.dosbox-pure: 0-unstable-2026-09-15 -> 0-unstable-2026-11-07
Date: Thu, 12 Nov 2026 11:10:56 +0000
Message-ID: <587134.patch.d022725cd426@nixpkgs.nixlore.dev>
In-Reply-To: <587134@nixpkgs.nixlore.dev>
References: <587134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587134/commits/d022725cd426897ed9d457b7963fcf82f4ca2a40
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved from GitHub to Codeberg; the GitHub repository now
only contains a README pointing to the new location.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/dosbox-pure.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
index a59557cd755a..4a823b8cff4f 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox-pure.nix
@@ -1,17 +1,17 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   mkLibretroCore,
 }:
 mkLibretroCore {
   core = "dosbox-pure";
-  version = "0-unstable-2026-09-15";
+  version = "0-unstable-2026-11-07";
 
-  src = fetchFromGitHub {
-    owner = "schellingb";
+  src = fetchFromCodeberg {
+    owner = "schelling";
     repo = "dosbox-pure";
-    rev = "73e03aa145e0549ed4d5a20f8e65532714da33f5";
-    hash = "sha256-0X15trbBZWxguG8ZfeSRtEx0cYYUkiNeDWOFad4KlQw=";
+    rev = "9cccfa21cb117edf94fbcd1a26b2dee8b12db598";
+    hash = "sha256-jA9ZPqykpcrexrjVXpKnB27n5mSH98EUJK6cTI44F3s=";
   };
 
   hardeningDisable = [ "format" ];
@@ -19,7 +19,7 @@ mkLibretroCore {
 
   meta = {
     description = "Port of DOSBox to libretro aiming for simplicity and ease of use";
-    homepage = "https://github.com/schellingb/dosbox-pure";
+    homepage = "https://codeberg.org/schelling/dosbox-pure";
     license = lib.licenses.gpl2Only;
   };
 }
