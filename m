From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] np2kai: add iedame to maintainers
Date: Sun, 01 Nov 2026 16:37:01 +0000
Message-ID: <581823.patch.a3ef3b481144@nixpkgs.nixlore.dev>
In-Reply-To: <581823@nixpkgs.nixlore.dev>
References: <581823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581823/commits/a3ef3b481144f1c1cac72b330b74c4301e6ddc14
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/np/np2kai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index 4448b4c31cd8..f8f7e2da12b3 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Information on the repo is untrustworthy.
     # This is a fork from the original np2, which lacked any licensing information for most of its code -> Unfree
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     mainProgram = "sdlnp21kai";
     platforms = lib.platforms.x86;
   };
