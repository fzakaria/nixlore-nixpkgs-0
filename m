From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-crypt: add maintainer luochen1990
Date: Thu, 22 Oct 2026 15:44:42 +0000
Message-ID: <577430.patch.94b236fa81fd@nixpkgs.nixlore.dev>
In-Reply-To: <577430@nixpkgs.nixlore.dev>
References: <577430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577430/commits/94b236fa81fd48216b7dd458804b34d216cd3d08
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GLM-5.3)
---
 pkgs/by-name/gi/git-crypt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-crypt/package.nix b/pkgs/by-name/gi/git-crypt/package.nix
index 8f6eb5bb0ab2..13e5c6a10fe2 100644
--- a/pkgs/by-name/gi/git-crypt/package.nix
+++ b/pkgs/by-name/gi/git-crypt/package.nix
@@ -72,7 +72,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     downloadPage = "https://github.com/AGWA/git-crypt/releases";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ dochang ];
+    maintainers = with lib.maintainers; [
+      dochang
+      luochen1990
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "git-crypt";
   };
