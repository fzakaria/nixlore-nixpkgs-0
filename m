From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npc: 1.0.1 -> 1.0.2
Date: Mon, 02 Nov 2026 14:31:21 +0000
Message-ID: <582253.patch.4e02e1549ace@nixpkgs.nixlore.dev>
In-Reply-To: <582253@nixpkgs.nixlore.dev>
References: <582253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582253/commits/4e02e1549ace96d9dd767f81c3b004b23a54a34c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
index dd2ac805a973..15a599502e6e 100644
--- a/pkgs/by-name/np/npc/package.nix
+++ b/pkgs/by-name/np/npc/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npc";
-  version = "1.0.1";
+  version = "1.0.2";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "samestep";
     repo = "npc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zimu94nLhfOa7kKBqpkOlGYvKN6NOIq4dr3qHQXHMG8=";
+    hash = "sha256-V/yc0GtpLAtLflaD7MiREfmDsDEHzH7CY9cH0d1KKKs=";
   };
 
-  cargoHash = "sha256-HqQu/Gt5S9iBgHCFPLFlCOGzPM121Ai4HKhh/h49rZA=";
+  cargoHash = "sha256-AcUet69xxrm8Vnb7vex8kDeGawx6j2vTPzCv6SrsIlM=";
 
   env = {
     GIT_BIN = lib.getExe git;
