From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xemu: add iedame to maintainers
Date: Thu, 19 Nov 2026 13:14:30 +0000
Message-ID: <590464.patch.d85fa64eef1b@nixpkgs.nixlore.dev>
In-Reply-To: <590464@nixpkgs.nixlore.dev>
References: <590464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590464/commits/d85fa64eef1b7490edced37fccb59f403111c271
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xe/xemu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index 03c61bf14337..8f2f181a0f87 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "xemu";
     maintainers = with lib.maintainers; [
+      iedame
       marcin-serwin
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
