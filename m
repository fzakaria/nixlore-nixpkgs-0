From: "mochie~!" <187453775+mochienya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beammp-launcher: add mochienya as maintainer
Date: Sun, 12 Oct 2025 15:13:21 +0000
Message-ID: <451372.patch.a62cd3db1d1c@nixpkgs.nixlore.dev>
In-Reply-To: <451372@nixpkgs.nixlore.dev>
References: <451372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451372/commits/a62cd3db1d1cc8cad450ad4d0a46402d0bbf067a
X-GitHub-Login: mochienya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beammp-launcher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
index 6ef83abe354b..a6dec6c17019 100644
--- a/pkgs/by-name/be/beammp-launcher/package.nix
+++ b/pkgs/by-name/be/beammp-launcher/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/BeamMP/BeamMP-Launcher";
     license = lib.licenses.agpl3Only;
     mainProgram = "BeamMP-Launcher";
-    maintainers = [ lib.maintainers.Andy3153 ];
+    maintainers = with lib.maintainers; [
+      Andy3153
+      mochienya
+    ];
     platforms = lib.platforms.linux;
   };
 })
