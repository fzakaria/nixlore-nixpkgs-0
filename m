From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wesnoth: add maintainer iedame
Date: Wed, 01 Oct 2025 18:26:30 +0000
Message-ID: <447802.patch.8c34dffa7679@nixpkgs.nixlore.dev>
In-Reply-To: <447802@nixpkgs.nixlore.dev>
References: <447802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447802/commits/8c34dffa76790d69da8bccfe2035fed67b06228c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index a50355909457..16663c625477 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       niklaskorz
+      iedame
     ];
     platforms = lib.platforms.unix;
     mainProgram = "wesnoth";
