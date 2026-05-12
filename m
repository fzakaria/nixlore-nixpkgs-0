From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yatto: 1.2.0 -> 1.4.0
Date: Tue, 12 May 2026 03:36:32 +0000
Message-ID: <519239.patch.c7cd74a3ae08@nixpkgs.nixlore.dev>
In-Reply-To: <519239@nixpkgs.nixlore.dev>
References: <519239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519239/commits/c7cd74a3ae08481926c961da766eb9fa98bcfd70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yatto/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yatto/package.nix b/pkgs/by-name/ya/yatto/package.nix
index f1b83d1a9291..c5e6562adb76 100644
--- a/pkgs/by-name/ya/yatto/package.nix
+++ b/pkgs/by-name/ya/yatto/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "yatto";
-  version = "1.2.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "handlebargh";
     repo = "yatto";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sso0LlKzE/OJILCf7O5mdPgk6BUTiziQq2tcxcPMtkI=";
+    hash = "sha256-W0e9aSzbIJtWns3SNcfjqf9iStJC3hNxcaKwR96HBEw=";
   };
 
-  vendorHash = "sha256-8bCk6c/EyghsHKLinWGIJhbl76j3V/rzTmrCWh+5cIU=";
+  vendorHash = "sha256-XpS/iQWALoPBncVneCQfLY+oJqTlr6xrYTqsNnnAANc=";
 
   ldflags = [
     "-s"
