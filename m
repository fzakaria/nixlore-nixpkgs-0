From: "Euclid Projects" <e.hasanov.250194@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] Replace kwindowsystem with internalKF5 version
Date: Tue, 04 Aug 2026 03:14:39 +0000
Message-ID: <549013.patch.88f2626288a4@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/88f2626288a4f7fc9248a890dc480e6a5283bb43
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lumina/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lumina/default.nix b/pkgs/desktops/lumina/default.nix
index 8efde941304a..c3ba895c711d 100644
--- a/pkgs/desktops/lumina/default.nix
+++ b/pkgs/desktops/lumina/default.nix
@@ -10,7 +10,7 @@ let
 
       preRequisitePackages = [
         pkgs.fluxbox
-        pkgs.libsForQt5.kwindowsystem
+        pkgs.libsForQt5.__internalKF5.kwindowsystem
         pkgs.numlockx
         pkgs.qt5.qtsvg
         pkgs.xscreensaver
