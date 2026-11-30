From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatpak: add luckshiba to maintainers
Date: Mon, 30 Nov 2026 18:01:17 +0000
Message-ID: <595692.patch.3be830eb64a1@nixpkgs.nixlore.dev>
In-Reply-To: <595692@nixpkgs.nixlore.dev>
References: <595692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595692/commits/3be830eb64a19f4c2ac8cb7625c6a6b489907abb
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
