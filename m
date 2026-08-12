From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sv-lang_10: add gonsolo to maintainers
Date: Wed, 12 Aug 2026 14:26:54 +0000
Message-ID: <551902.patch.722cbd34a756@nixpkgs.nixlore.dev>
In-Reply-To: <551902@nixpkgs.nixlore.dev>
References: <551902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551902/commits/722cbd34a75605510eb79758412e9f0cc9cb494c
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/sv/sv-lang_10/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sv/sv-lang_10/package.nix b/pkgs/by-name/sv/sv-lang_10/package.nix
index 48181af62c10..32af50ad3315 100644
--- a/pkgs/by-name/sv/sv-lang_10/package.nix
+++ b/pkgs/by-name/sv/sv-lang_10/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       sharzy
       carlossless
+      gonsolo
     ];
     mainProgram = "slang";
     platforms = lib.platforms.all;
