From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npc: 1.0.0 -> 1.0.1
Date: Mon, 28 Sep 2026 20:33:53 +0000
Message-ID: <568011.patch.be4468b0eec7@nixpkgs.nixlore.dev>
In-Reply-To: <568011@nixpkgs.nixlore.dev>
References: <568011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568011/commits/be4468b0eec7f852cea8d7317d0a17cd0dca4a57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
index 2db793cf7b82..dd2ac805a973 100644
--- a/pkgs/by-name/np/npc/package.nix
+++ b/pkgs/by-name/np/npc/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npc";
-  version = "1.0.0";
+  version = "1.0.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "samestep";
     repo = "npc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qgg1WwxcpqxmK+xchIWbGQ/EXUJdYje9++CziTFnmtA=";
+    hash = "sha256-zimu94nLhfOa7kKBqpkOlGYvKN6NOIq4dr3qHQXHMG8=";
   };
 
-  cargoHash = "sha256-cxkVBKqFmlHjUrmx2jbGmGgrrZLpVmi/o6HzDKckudQ=";
+  cargoHash = "sha256-HqQu/Gt5S9iBgHCFPLFlCOGzPM121Ai4HKhh/h49rZA=";
 
   env = {
     GIT_BIN = lib.getExe git;
