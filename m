From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sipp: add kamadorueda to maintainers
Date: Mon, 07 Dec 2026 21:50:57 +0000
Message-ID: <598961.patch.84c9ec6162ed@nixpkgs.nixlore.dev>
In-Reply-To: <598961@nixpkgs.nixlore.dev>
References: <598961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598961/commits/84c9ec6162ed58508b8de648b7a76f98e61fc723
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/si/sipp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/sipp/package.nix b/pkgs/by-name/si/sipp/package.nix
index 77883e9d3b87..df20d58b44fb 100644
--- a/pkgs/by-name/si/sipp/package.nix
+++ b/pkgs/by-name/si/sipp/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SIPp testing tool";
     mainProgram = "sipp";
     license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ kamadorueda ];
     platforms = lib.platforms.unix;
   };
 })
