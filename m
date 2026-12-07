From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] youtubeuploader: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:51:15 +0000
Message-ID: <598965.patch.eb94beaff2fe@nixpkgs.nixlore.dev>
In-Reply-To: <598965@nixpkgs.nixlore.dev>
References: <598965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598965/commits/eb94beaff2fe827bb290b02edc96a25f3db9b3e4
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/yo/youtubeuploader/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yo/youtubeuploader/package.nix b/pkgs/by-name/yo/youtubeuploader/package.nix
index 0b705f768a8b..71521ff707b8 100644
--- a/pkgs/by-name/yo/youtubeuploader/package.nix
+++ b/pkgs/by-name/yo/youtubeuploader/package.nix
@@ -35,6 +35,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/porjo/youtubeuploader";
     changelog = "https://github.com/porjo/youtubeuploader/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "youtubeuploader";
     platforms = lib.platforms.unix;
   };
