From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtemu: move icon to spec-compliant location
Date: Sun, 15 Feb 2026 23:33:57 +0000
Message-ID: <490863.patch.dd7cc795c671@nixpkgs.nixlore.dev>
In-Reply-To: <490863@nixpkgs.nixlore.dev>
References: <490863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490863/commits/dd7cc795c67170bb62eca056739c3271a87d35fa
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qtemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qtemu/default.nix b/pkgs/applications/virtualization/qtemu/default.nix
index bc415d463712..354bcbfcd72c 100644
--- a/pkgs/applications/virtualization/qtemu/default.nix
+++ b/pkgs/applications/virtualization/qtemu/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
 
     # upstream lacks an install method
     install -D -t $out/share/applications qtemu.desktop
-    install -D -t $out/share/pixmaps qtemu.png
+    install -D -t $out/share/icons/hicolor/32x32/apps qtemu.png
     install -D -t $out/bin qtemu
 
     # make sure that the qemu-* executables are found
