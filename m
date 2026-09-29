From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] winetricks: add ferris-qq to maintainers
Date: Tue, 29 Sep 2026 23:41:36 +0000
Message-ID: <568434.patch.22dab8054ea7@nixpkgs.nixlore.dev>
In-Reply-To: <568434@nixpkgs.nixlore.dev>
References: <568434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568434/commits/22dab8054ea7c17cf7c93c291f4abe0217026077
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

winetricks has no maintainers.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/applications/emulators/wine/winetricks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/wine/winetricks.nix b/pkgs/applications/emulators/wine/winetricks.nix
index 346b14c453f3..621f9c858c5e 100644
--- a/pkgs/applications/emulators/wine/winetricks.nix
+++ b/pkgs/applications/emulators/wine/winetricks.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "winetricks";
     license = lib.licenses.lgpl21;
     homepage = "https://github.com/Winetricks/winetricks";
+    maintainers = with lib.maintainers; [ ferris-qq ];
     platforms = with lib.platforms; linux ++ darwin;
   };
 })
