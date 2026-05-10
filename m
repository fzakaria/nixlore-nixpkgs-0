From: "Lorenzo Setale" <lorenzo@setale.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] schedctl: restricts to GNU/Linux only
Date: Sun, 10 May 2026 17:59:39 +0000
Message-ID: <518782.patch.a63be6657fc2@nixpkgs.nixlore.dev>
In-Reply-To: <518782@nixpkgs.nixlore.dev>
References: <518782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518782/commits/a63be6657fc2b05ed86db826ac3ffb09e162c680
X-GitHub-Login: koalalorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lorenzo Setale <lorenzo@setale.me>
---
 pkgs/by-name/sc/schedctl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sc/schedctl/package.nix b/pkgs/by-name/sc/schedctl/package.nix
index 99f53dd2d550..fb4587bc6d36 100644
--- a/pkgs/by-name/sc/schedctl/package.nix
+++ b/pkgs/by-name/sc/schedctl/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/schedkit";
     license = lib.licenses.asl20;
     mainProgram = "schedctl";
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       koalalorenzo
     ];
