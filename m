From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nestopia-ue: add iedame to maintainers
Date: Sun, 06 Dec 2026 11:00:41 +0000
Message-ID: <598279.patch.39681353412b@nixpkgs.nixlore.dev>
In-Reply-To: <598279@nixpkgs.nixlore.dev>
References: <598279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598279/commits/39681353412b042c9af26241db5cc4e8541c56aa
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ne/nestopia-ue/jg.nix      | 2 +-
 pkgs/by-name/ne/nestopia-ue/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nestopia-ue/jg.nix b/pkgs/by-name/ne/nestopia-ue/jg.nix
index d916d6d08bfa..de709b11f1e4 100644
--- a/pkgs/by-name/ne/nestopia-ue/jg.nix
+++ b/pkgs/by-name/ne/nestopia-ue/jg.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/jgemu/jg";
     changelog = "https://gitlab.com/jgemu/jg/-/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.zlib;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ne/nestopia-ue/package.nix b/pkgs/by-name/ne/nestopia-ue/package.nix
index 7bb98df31a2f..418001d47a1a 100644
--- a/pkgs/by-name/ne/nestopia-ue/package.nix
+++ b/pkgs/by-name/ne/nestopia-ue/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3 # QTea
     ];
     mainProgram = "nestopia";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.linux;
   };
 })
