From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] xosd-xft: move updateScript to passthru
Date: Mon, 04 May 2026 14:38:15 +0000
Message-ID: <516531.patch.1bee13b6baf4@nixpkgs.nixlore.dev>
In-Reply-To: <516531@nixpkgs.nixlore.dev>
References: <516531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516531/commits/1bee13b6baf46f6f49bf6814b790bcea275a3361
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosd-xft/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xo/xosd-xft/package.nix b/pkgs/by-name/xo/xosd-xft/package.nix
index bf44b4f28692..1cc64eddf60d 100644
--- a/pkgs/by-name/xo/xosd-xft/package.nix
+++ b/pkgs/by-name/xo/xosd-xft/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/osd-echo";
   versionCheckProgramArg = "--help";
 
-  updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Show text content with Xft/TTF fonts on X11 display";
