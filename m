From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatpak: add luckshiba to maintainers
Date: Mon, 30 Nov 2026 19:43:50 +0000
Message-ID: <595756.patch.8e9454a6cc8e@nixpkgs.nixlore.dev>
In-Reply-To: <595756@nixpkgs.nixlore.dev>
References: <595756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595756/commits/8e9454a6cc8e447490c63d34cff4fa0ea1c06727
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3be830eb64a19f4c2ac8cb7625c6a6b489907abb)
---
 pkgs/by-name/fl/flatpak/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 2336bd043c20..8ebd0d9462f4 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -296,7 +296,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://flatpak.org/";
     changelog = "https://github.com/flatpak/flatpak/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ getchoo ];
+    maintainers = with lib.maintainers; [
+      getchoo
+      luckshiba
+    ];
     mainProgram = "flatpak";
     platforms = lib.platforms.linux;
     pkgConfigModules = [ "flatpak" ];
