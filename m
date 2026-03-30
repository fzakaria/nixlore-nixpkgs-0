From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] radicle-desktop: add radicle team as maintainer
Date: Mon, 30 Mar 2026 18:07:08 +0000
Message-ID: <505062.patch.e2638715837d@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/e2638715837d3eb5182ff0b5fbb732cf6f162ae4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b7851ae664e2a8662cd37d550c5e0b82b285e509)
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index c97b2c2a3e5d..48b3ecade297 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -125,11 +125,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://app.radicle.xyz/nodes/seed.radicle.xyz/rad:z4D5UCArafTzTQpDZNQRuqswh3ury/tree/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      matthiasbeyer
-      defelo
-      faukah
-    ];
+    teams = [ lib.teams.radicle ];
+    maintainers = with lib.maintainers; [ faukah ];
     mainProgram = "radicle-desktop";
   };
 })
