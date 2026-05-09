From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.koi: clarify license
Date: Sat, 09 May 2026 07:33:38 +0000
Message-ID: <518298.patch.12d3fc1838ce@nixpkgs.nixlore.dev>
In-Reply-To: <518298@nixpkgs.nixlore.dev>
References: <518298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518298/commits/12d3fc1838ce7863d55dc659af3813d2e1d873fa
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/koi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
index 9350705ff9e9..389a0fce462a 100644
--- a/pkgs/kde/third-party/koi/default.nix
+++ b/pkgs/kde/third-party/koi/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
       - Hide application to system tray
       - Toggle between LIGHT/DARK themes by clicking mouse wheel
     '';
-    license = lib.licenses.lgpl3;
+    license = lib.licenses.lgpl3Only;
     platforms = lib.platforms.linux;
     changelog = "https://github.com/baduhai/Koi/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/baduhai/Koi";
