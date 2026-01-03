From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] angband: add x123 as maintainer
Date: Sat, 03 Jan 2026 11:12:46 +0000
Message-ID: <476555.patch.95aceef18ee4@nixpkgs.nixlore.dev>
In-Reply-To: <476555@nixpkgs.nixlore.dev>
References: <476555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476555/commits/95aceef18ee4510cd59785af19d0cf5d9e6302a7
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/angband/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/angband/package.nix b/pkgs/by-name/an/angband/package.nix
index 11e9bf5bb803..d5b71b29c3a8 100644
--- a/pkgs/by-name/an/angband/package.nix
+++ b/pkgs/by-name/an/angband/package.nix
@@ -46,7 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://angband.github.io/angband";
     description = "Single-player roguelike dungeon exploration game";
     mainProgram = "angband";
-    maintainers = [ lib.maintainers.kenran ];
+    maintainers = with lib.maintainers; [
+      kenran
+      x123
+    ];
     changelog = "https://github.com/angband/angband/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
