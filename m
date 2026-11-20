From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rogue: add iedame to maintainers
Date: Fri, 20 Nov 2026 22:24:32 +0000
Message-ID: <591039.patch.123d9dfffba6@nixpkgs.nixlore.dev>
In-Reply-To: <591039@nixpkgs.nixlore.dev>
References: <591039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591039/commits/123d9dfffba6dc4d5756501c0744a644a1e0440b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ro/rogue/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rogue/package.nix b/pkgs/by-name/ro/rogue/package.nix
index ac7545da013b..2c41ce5e820b 100644
--- a/pkgs/by-name/ro/rogue/package.nix
+++ b/pkgs/by-name/ro/rogue/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "rogue";
     platforms = lib.platforms.all;
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
