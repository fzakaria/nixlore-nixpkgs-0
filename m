From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] secretive: add iedame to maintainers
Date: Tue, 01 Dec 2026 17:45:54 +0000
Message-ID: <596199.patch.3ba1db770bd2@nixpkgs.nixlore.dev>
In-Reply-To: <596199@nixpkgs.nixlore.dev>
References: <596199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596199/commits/3ba1db770bd2a1a2040b30c3efcd5c49f8bf2bef
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/se/secretive/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/secretive/package.nix b/pkgs/by-name/se/secretive/package.nix
index da964b432812..898127daf442 100644
--- a/pkgs/by-name/se/secretive/package.nix
+++ b/pkgs/by-name/se/secretive/package.nix
@@ -30,7 +30,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/maxgoedjen/secretive";
     changelog = "https://github.com/maxgoedjen/secretive/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ shgew ];
+    maintainers = with lib.maintainers; [
+      shgew
+      iedame
+    ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
