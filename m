From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gdlauncher-carbon: correct platforms, add mainProgram
Date: Thu, 03 Dec 2026 19:00:32 +0000
Message-ID: <597169.patch.a129365bf122@nixpkgs.nixlore.dev>
In-Reply-To: <597169@nixpkgs.nixlore.dev>
References: <597169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597169/commits/a129365bf1222b91943c062aebac55596fc4eed5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gd/gdlauncher-carbon/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index a6da926d0698..489f580b204a 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -138,7 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
       huantian
       TsubakiDev
     ];
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "gdlauncher-carbon";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
