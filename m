From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.kde-material-you-colors: add baksa to maintainers
Date: Wed, 28 Oct 2026 19:57:07 +0000
Message-ID: <580213.patch.a1a2b5822d5e@nixpkgs.nixlore.dev>
In-Reply-To: <580213@nixpkgs.nixlore.dev>
References: <580213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580213/commits/a1a2b5822d5e0ffc98b5b5024b6d89cbdd7d4874
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kde-material-you-colors/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kd/kde-material-you-colors/package.nix b/pkgs/by-name/kd/kde-material-you-colors/package.nix
index 10d478e171a4..c4bbbcb575f7 100644
--- a/pkgs/by-name/kd/kde-material-you-colors/package.nix
+++ b/pkgs/by-name/kd/kde-material-you-colors/package.nix
@@ -43,7 +43,10 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
     homepage = "https://store.kde.org/p/2136963";
     description = "Automatic color scheme generator from your wallpaper for KDE Plasma powered by Material You";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ issai ];
+    maintainers = with lib.maintainers; [
+      issai
+      baksa
+    ];
     mainProgram = "kde-material-you-colors";
   };
 })
