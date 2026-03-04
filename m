From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentabletdriver: move icon to spec-compliant location
Date: Wed, 04 Mar 2026 01:31:57 +0000
Message-ID: <496428.patch.c3840ace1548@nixpkgs.nixlore.dev>
In-Reply-To: <496428@nixpkgs.nixlore.dev>
References: <496428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496428/commits/c3840ace1548eea21f8d2091977064092c2329a1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index ea6735f171dc..d435bdc16f36 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -97,7 +97,7 @@ buildDotnetModule (finalAttrs: {
     mv $out/bin/OpenTabletDriver.Daemon $out/bin/otd-daemon
     mv $out/bin/OpenTabletDriver.UX.Gtk $out/bin/otd-gui
 
-    install -Dm644 $src/OpenTabletDriver.UX/Assets/otd.png -t $out/share/pixmaps
+    install -Dm644 $src/OpenTabletDriver.UX/Assets/otd.png -t $out/share/icons
 
     # Generate udev rules from source
     mkdir -p $out/lib/udev/rules.d
