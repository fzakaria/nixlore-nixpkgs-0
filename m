From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tinywl: build by wlroots_0_20
Date: Tue, 24 Feb 2026 02:00:17 +0000
Message-ID: <493519.patch.74f62ab758fa@nixpkgs.nixlore.dev>
In-Reply-To: <493519@nixpkgs.nixlore.dev>
References: <493519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493519/commits/74f62ab758faffffeb086d8ce4e0830196388d68
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fc903482894..c313d57f7046 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10659,7 +10659,7 @@ with pkgs;
   transmission_4-qt = transmission_4-qt5;
 
   tinywl = callPackage ../applications/window-managers/tinywl {
-    wlroots = wlroots_0_19;
+    wlroots = wlroots_0_20;
   };
 
   tuxclocker = libsForQt5.callPackage ../applications/misc/tuxclocker {
